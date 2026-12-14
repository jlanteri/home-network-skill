# Connecting machines: files, screens and printers

All of this is for devices the user owns on a network they administer.

## Why devices cannot see each other

Check in this order:
1. **Different networks.** One device on the guest SSID, or on the ISP gateway's network behind double NAT. Compare IP ranges (see diagnostics.md, section 4).
2. **Client / AP isolation** enabled on the SSID. Correct for guest networks, wrong for the main one.
3. **Firewall profile.** Windows set the network to "Public" instead of "Private." On macOS, check Firewall settings for blocked sharing services.
4. **Discovery protocols blocked.** mDNS/Bonjour (printers, AirPlay, Macs) and SSDP do not cross subnets or VLANs without an mDNS reflector on the router.
5. **Sharing not turned on** on the target machine.

## File sharing

- **SMB** is the standard for Mac, Windows and Linux. Use SMB 3 with encryption where supported. Disable SMBv1 everywhere; it is obsolete and was the vector for WannaCry.
  - macOS: System Settings > General > Sharing > File Sharing. Share specific folders, not the whole disk.
  - Windows: share specific folders and grant access to named users, not "Everyone."
  - Connect with a user account and password, never guest access.
- **A NAS** is the right answer for shared storage used by several people. Keep its firmware current, turn off its cloud or remote-access features unless needed, and never port-forward it to the internet. NAS devices exposed to the internet are a common ransomware target.
- **Large one-off transfers:** a direct Ethernet cable or a USB-C/Thunderbolt cable between machines is often faster and simpler than the network.

## Screen sharing and remote control

- Inside the home: built-in tools (macOS Screen Sharing, Windows Remote Desktop on Pro editions) are fine, with strong account passwords.
- **From outside the home:** never port-forward RDP, VNC or SSH to the internet. Use a VPN into the home network (WireGuard on the router, or a reputable mesh VPN such as Tailscale) or a reputable remote-support tool with MFA. Exposed RDP is one of the most attacked services on the internet.

## Printers

- Give the printer a DHCP reservation so its address does not change.
- Use driverless printing (AirPrint, IPP Everywhere, Mopria) where possible instead of vendor driver bundles.
- Update printer firmware and disable services not used (Wi-Fi Direct, FTP, Telnet, cloud print features).
- If the printer is on an IoT network, the router needs an mDNS reflector or a firewall rule allowing printing from the main network to that one device only.

## SSH between machines (technical users)

- Key-based authentication, password authentication off, no root login.
- Only on the LAN or over a VPN, never exposed directly to the internet.

## Remote access to the home network in general

Preferred order:
1. A VPN (WireGuard or a reputable mesh VPN) with MFA on the account.
2. The vendor's own remote management with MFA, if trusted and needed.
3. Port forwarding a single service: avoid. If the user insists, explain the risk, restrict it to one hardened service, keep it patched, and prefer a VPN anyway.
