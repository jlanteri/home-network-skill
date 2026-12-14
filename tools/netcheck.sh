#!/bin/bash
# netcheck.sh - read-only home network health and exposure check for macOS
# Built-in macOS tools only. No sudo, no installs, no settings changed.
# Scans only your own local subnet (/24) and only a short list of risky ports.
# MAC addresses are partly redacted in the report (vendor prefix kept).
# Use only on networks you own or administer. Provided as is, without warranty.
# License: MIT (see LICENSE). Last reviewed: December 2026.
#
# Run:  bash ~/Downloads/netcheck.sh
# Report is saved to ~/Desktop/netcheck-report.txt

set -u
REPORT="$HOME/Desktop/netcheck-report.txt"
TMP="$(mktemp -d)"
exec > >(tee "$REPORT") 2>&1

hr() { printf '\n==================== %s ====================\n' "$1"; }
redact_mac() { sed -E 's/(([0-9a-fA-F]{1,2}:){3})([0-9a-fA-F]{1,2}:){2}[0-9a-fA-F]{1,2}/\1xx:xx:xx/g'; }

echo "Home network check - $(date)"
echo "Read-only. Nothing on your Mac or network is changed."

hr "1. macOS and interfaces"
sw_vers
IFACE="$(route -n get default 2>/dev/null | awk '/interface:/{print $2}')"
GW="$(route -n get default 2>/dev/null | awk '/gateway:/{print $2}')"
MYIP="$(ipconfig getifaddr "$IFACE" 2>/dev/null)"
MASK="$(ipconfig getoption "$IFACE" subnet_mask 2>/dev/null)"
echo "Default interface: ${IFACE:-unknown}"
echo "This Mac's IP:     ${MYIP:-unknown}"
echo "Subnet mask:       ${MASK:-unknown}"
echo "Default gateway:   ${GW:-unknown}"
networksetup -listallhardwareports | grep -E "Hardware Port|Device" | redact_mac
case "$MYIP" in 169.254.*) echo "WARNING: self-assigned address, DHCP failed";; esac

hr "2. Wi-Fi link (if on Wi-Fi)"
system_profiler SPAirPortDataType 2>/dev/null \
  | awk '/Current Network Information:/{f=1} f&&/Other Local Wi-Fi Networks:/{exit} f' \
  | grep -E "PHY Mode|Channel|Security|Signal / Noise|Transmit Rate|MCS" | sed 's/^ *//'
echo "(Network name intentionally not printed.)"

hr "3. DNS"
scutil --dns | awk '/resolver #1/{f=1} f&&/nameserver/{print} /resolver #2/{exit}'
for d in apple.com google.com; do
  t=$( { /usr/bin/time -p dscacheutil -q host -a name "$d" >/dev/null; } 2>&1 | awk '/real/{print $2}')
  echo "Lookup $d: ${t}s"
done

hr "4. Double NAT check (first hops)"
traceroute -n -m 4 -q 1 -w 2 1.1.1.1 2>/dev/null
echo "If two or more of the first hops are private addresses (192.168.x, 10.x, 172.16-31.x),"
echo "you have two routers doing NAT (for example an ISP gateway plus your own router in router mode)."

hr "5. Latency and loss (about 60 seconds)"
echo "--- Gateway ($GW) ---"
ping -c 30 -i 0.5 "$GW" 2>/dev/null | tail -2
echo "--- Internet (1.1.1.1) ---"
ping -c 30 -i 0.5 1.1.1.1 2>/dev/null | tail -2

hr "6. Speed and responsiveness (about 20 seconds)"
if command -v networkQuality >/dev/null; then networkQuality -v 2>/dev/null | grep -vE "^$"; fi

hr "7. This Mac's firewall and sharing"
FW=/usr/libexec/ApplicationFirewall/socketfilterfw
$FW --getglobalstate 2>/dev/null
$FW --getstealthmode 2>/dev/null
$FW --getblockall 2>/dev/null
echo "--- Services listening for network connections on this Mac ---"
netstat -an -p tcp 2>/dev/null | awk '/LISTEN/{print $4}' | grep -vE '^127\.|^::1|^\*\.\*$' | sort -u
echo "Key: .22 Remote Login (SSH) | .445 File Sharing | .5900 Screen Sharing | .3283 Remote Management | .7000 AirPlay Receiver"

hr "8. Devices on your local network"
if [ "$MASK" = "255.255.255.0" ] && [ -n "$MYIP" ]; then
  NET="${MYIP%.*}"
  echo "Sweeping ${NET}.1-254 (your own /24 only)..."
  for i in $(seq 1 254); do ping -c 1 -t 1 "${NET}.$i" >/dev/null 2>&1 & done
  wait
else
  echo "Subnet is not a /24 ($MASK). Skipping sweep; using existing ARP table only."
fi
arp -an | grep -v incomplete | awk '{print $2, $4}' | tr -d '()' | sort -t . -k4 -n | redact_mac | tee "$TMP/hosts.txt"
echo "Device count: $(wc -l < "$TMP/hosts.txt" | tr -d ' ')"

hr "9. Risky open ports on your own devices"
echo "Checks a short list of ports that should rarely be open on a home LAN."
PORTS="21 22 23 80 443 445 554 1883 1900 3389 5000 5900 7547 8080 8443 49152"
while read -r ip mac; do
  (
    open=""
    for p in $PORTS; do nc -z -G 1 "$ip" "$p" >/dev/null 2>&1 && open="$open $p"; done
    [ -n "$open" ] && echo "$ip ($mac):$open"
  ) &
done < "$TMP/hosts.txt"
wait
echo "Key: 21 FTP | 22 SSH | 23 Telnet | 80/443/8080/8443 web admin | 445 SMB | 554 camera stream (RTSP)"
echo "     1883 MQTT | 1900/49152 UPnP | 3389 Remote Desktop | 5000 UPnP/NAS | 5900 VNC | 7547 ISP remote mgmt (TR-069)"

hr "10. Gateway admin exposure"
for p in 22 23 80 443 7547 8080 8443; do
  nc -z -G 2 "$GW" "$p" >/dev/null 2>&1 && echo "Gateway port $p open (LAN side)"
done

hr "11. macOS updates pending"
softwareupdate -l 2>&1 | grep -vE "^Software Update Tool|^Finding available"

rm -rf "$TMP"
echo
echo "Done. Report saved to: $REPORT"
echo "MACs are partly redacted and no Wi-Fi name is included. Treat the report as private: it describes your network."
