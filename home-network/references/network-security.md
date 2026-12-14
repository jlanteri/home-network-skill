# Network security baseline

A hardening checklist for home and small-office networks, in priority order. It reflects widely accepted guidance (CISA, NSA home network guidance, NIST and CIS basics) adapted for homes. Apply changes one at a time with a backup of the router config first.

## 1. Router administration

- Change the default admin password to a long unique passphrase stored in a password manager. Change the admin username too if the router allows it.
- Enable MFA on the vendor's cloud account if the router is managed through an app.
- Turn **off** remote administration from the internet (WAN-side admin). Manage from inside the home or through a VPN.
- Admin interface over HTTPS where supported.
- Record the router model, firmware version and the factory-reset procedure somewhere safe (not in a public or shared note).

## 2. Firmware and lifecycle

- Automatic firmware updates on. Check quarterly if automatic updates are not available.
- Replace routers, access points, NAS devices and cameras that are past their vendor's end of support. Unpatched edge devices are a favorite target of botnets and state-sponsored campaigns.
- Firmware only from the vendor.

## 3. Wi-Fi security

- WPA3-Personal, or WPA2/WPA3 transitional for older devices. Never WEP, WPA-TKIP or open.
- Long passphrase: 16+ characters, not reused anywhere.
- WPS off. It is a well-known weak point.
- SSID name should not identify the household, address or router model.
- Hiding the SSID and MAC filtering are not security controls. They add hassle without stopping a determined attacker.

## 4. Segmentation

- **Main network:** computers and phones the household trusts.
- **IoT network:** smart TVs, speakers, cameras, plugs, appliances. A separate SSID or VLAN that cannot reach the main network.
- **Guest network:** isolated from both, with client isolation on.
- Where the router supports it, block IoT devices from initiating connections to the main network while still allowing the main network to reach specific IoT devices (for casting or printing).

## 5. Exposure to the internet

- **UPnP off** by default. It lets any device on the LAN, including a compromised one, open ports to the internet. Turn it on only if a specific need is confirmed (some game consoles), and prefer manual, minimal port forwards in that case.
- No DMZ host.
- Review existing port forwards and delete any nobody can explain.
- Remote access through a VPN, not open ports (see connecting-machines.md).
- Check exposure from outside with a reputable tool that tests the user's own public IP only (for example the router's own security scan, or a well-known port-check site). Never scan anyone else's address.

## 6. DNS

- Use the ISP's DNS or a reputable encrypted resolver with malware filtering (for example Quad9 or Cloudflare's 1.1.1.2 families option). Set it on the router so every device benefits.
- Encrypted DNS (DoH or DoT) on the router or devices where supported.
- If router DNS settings changed without the user doing it, treat it as a possible compromise: see section 9.

## 7. Endpoints

The network is only as safe as the devices on it.
- OS and app updates automatic on every device.
- Built-in firewall on (Windows Defender Firewall, macOS Firewall).
- Reputable endpoint protection (built-in Microsoft Defender or XProtect is adequate for most homes).
- Change default passwords on every IoT device and camera. Turn off features not used.
- MFA on email, password manager, Apple/Google/Microsoft accounts and the router or mesh app.

## 8. Monitoring, lightly

- Review the router's client list monthly. Unknown device: identify it by name and vendor before assuming the worst; most are forgotten smart plugs.
- Turn on router security alerts or logs if available.
- Keep an offline or cloud backup of important data. Backups are the real defense against ransomware.

## 9. If compromise is suspected

Signs: DNS settings changed, unknown admin accounts, unexplained port forwards, router admin password no longer works, browser redirects on every device, unusual outbound traffic.

1. Disconnect the router from the internet (unplug WAN).
2. Factory reset the router.
3. Update firmware from the vendor before reconnecting, using a wired connection.
4. Reconfigure from scratch with new admin and Wi-Fi passwords. Do not restore the old config backup, since it may contain the attacker's changes.
5. Change passwords for important accounts from a known-clean device, starting with email.
6. Check endpoints for malware.
7. If the router is end of life, replace it rather than restoring it.

## 10. "Someone is on my Wi-Fi"

- Change the Wi-Fi passphrase, move to WPA3, turn off WPS, reconnect your own devices.
- Check for unknown admin accounts and port forwards while in the router.
- Do not attempt to identify, track, monitor or retaliate against the other person, and do not attack their devices. If there is a real security or legal concern, that is a matter for the ISP or local authorities.

## Out of scope

Regardless of who asks or why: cracking Wi-Fi passwords, capturing handshakes, deauthentication attacks, rogue or evil-twin access points, bypassing captive portals, sniffing other people's traffic, or accessing devices and networks the user does not own or administer.
