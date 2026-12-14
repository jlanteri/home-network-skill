# Diagnostics: measurements and what the numbers mean

All commands here are read-only. None of them change settings.

## 1. Speed tests (throughput)

Run each test three times and use the median. Close other heavy traffic first (backups, streaming, game downloads).

| Test | How | What it tells you |
|---|---|---|
| Wired at router | Laptop on Ethernet into a router LAN port | Ceiling of what the router and ISP deliver |
| Wired at modem/ONT | Laptop directly into modem (only if the modem hands out an address; some need a reboot when swapping devices) | Pure ISP performance |
| Wi-Fi next to router | Same device, same room, line of sight | Best-case radio performance |
| Wi-Fi in problem spot | Same device, where the user complains | Real-world radio performance |

Use a reputable test (the ISP's own, speed.cloudflare.com, fast.com or speedtest.net). On macOS, `networkQuality -v` is built in and also measures responsiveness under load.

**Reading the results**
- Wired at router should be roughly 85 to 95 percent of the plan speed. Below 70 percent consistently points at router or ISP.
- Wi-Fi next to the router on 5 GHz with a modern device: expect several hundred Mbps on Wi-Fi 6. Much lower points at the router's radio, band, channel width or the client device.
- Big drop between "next to router" and "problem spot": distance and walls. Fix is placement or another access point, not a faster plan.

## 2. Latency, jitter and loss

Speed is rarely the real complaint for video calls and games. Latency under load is.

```bash
# macOS / Linux: find the default gateway
route -n get default | grep gateway        # macOS
ip route | grep default                    # Linux

# Windows
ipconfig | findstr /i "Gateway"

# Ping the gateway, then a public host, for about a minute each
ping -c 60 <gateway-ip>        # macOS/Linux
ping -n 60 <gateway-ip>        # Windows
ping -c 60 1.1.1.1
```

| Result | Meaning |
|---|---|
| Gateway ping on Wi-Fi under 5 ms, steady | Radio link is healthy |
| Gateway ping on Wi-Fi spikes to 50 to 500 ms | Interference, weak signal, congestion or power saving on the client |
| Gateway fine, public host has loss or spikes | Problem is upstream: router WAN, modem, or ISP |
| Any packet loss on wired to the gateway | Bad cable, bad port or overloaded router. Never normal |

**Bufferbloat:** run a speed test and a ping at the same time (or use the Waveform bufferbloat test or `networkQuality`). If latency jumps by 100 ms or more during the download or upload, enable SQM / smart QoS on the router (see wifi-tuning.md, rung 4).

For path issues, a traceroute shows where delay begins:

```bash
traceroute 1.1.1.1        # macOS/Linux
tracert 1.1.1.1           # Windows
mtr -rwc 100 1.1.1.1      # Linux/macOS with mtr installed: best tool for intermittent loss
```

Loss that appears at one middle hop but not at later hops is usually just that router deprioritizing ping. Only loss that continues to the final hop matters.

## 3. Wi-Fi signal and noise

```bash
# macOS: hold Option and click the Wi-Fi icon for RSSI, noise, channel, PHY mode
# or, on recent macOS:
system_profiler SPAirPortDataType

# Windows
netsh wlan show interfaces

# Linux
iw dev            # find the interface name
iw dev <iface> link
nmcli dev wifi list
```

| RSSI (dBm) | Quality |
|---|---|
| -30 to -55 | Excellent |
| -56 to -67 | Good. Fine for calls and streaming |
| -68 to -75 | Fair. Expect slowdowns and occasional drops |
| Below -75 | Poor. Move the device, the router, or add an access point |

**SNR** (signal minus noise) matters as much as RSSI. Aim for 25 dB or better. Under 15 dB is unreliable regardless of RSSI.

Also note: band (2.4, 5, 6 GHz), channel, channel width and PHY mode (802.11ax = Wi-Fi 6, be = Wi-Fi 7). A modern laptop stuck on 2.4 GHz next to the router is a configuration problem, not a hardware one.

## 4. Address and DNS sanity

```bash
# macOS
ipconfig getifaddr en0
scutil --dns | grep nameserver

# Windows
ipconfig /all

# Linux
ip addr
resolvectl status
```

Look for:
- A `169.254.x.x` address: the device never got DHCP. Router DHCP problem or the device is not really connected.
- Two different private ranges on the same house (for example `192.168.0.x` and `192.168.1.x`): double NAT, usually an ISP gateway plus the user's own router. Causes gaming, VPN and device-discovery issues. Fix with bridge mode or IP passthrough on the ISP gateway.
- Unexpected DNS servers the user did not set: check the router's DNS settings and the device for unwanted VPN or security software. Unknown DNS changes on a router can indicate compromise; see network-security.md.

DNS speed test:

```bash
dig example.com              # macOS/Linux, look at "Query time"
nslookup example.com         # Windows
```

## 5. Router health

From the router admin page (read only):
- Uptime, CPU and memory load
- Firmware version and date of last update
- WAN status, error counters, and the modem's signal page if it is a cable modem (downstream power roughly -7 to +7 dBmV and SNR above about 33 dB are typical healthy ranges; uncorrectable errors climbing quickly point at the line, which is the ISP's job)
- Connected client count and which clients use the most traffic

## 6. Device inventory on the user's own LAN

Only on a network the user administers, and only the local subnet.

- First choice: the router's client list. It changes nothing and needs no tools.
- macOS / Linux / Windows: `arp -a` lists devices this machine has talked to recently.
- If deeper discovery is needed and the user agrees: `nmap -sn 192.168.1.0/24` (ping sweep only, replace with the user's own subnet). Do not run port or service scans against devices the user does not own, and do not scan beyond the local /24.

## Decision summary

1. Wired at router bad: ISP or router. Test at the modem to split them.
2. Wired good, Wi-Fi next to router good, problem spot bad: placement or coverage.
3. Wired good, Wi-Fi next to router bad: radio settings, band, channel or the client device.
4. Speed fine, calls or games bad: latency under load. Enable SQM.
5. Only one device bad: the device.
