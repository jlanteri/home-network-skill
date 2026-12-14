# Wi-Fi tuning: free fixes, in order

Before any change: export or photograph the current router settings, change one thing, re-test with the same method used in diagnostics.md, and keep a note of what changed.

## Rung 1: Placement

- Central in the home, roughly at the height of the devices it serves, ideally on a shelf.
- Out of cabinets, closets, basements and away from TVs, aquariums, mirrors, metal shelving and microwaves.
- Antennas (if external): mix of vertical and horizontal often helps mixed devices.
- Move the stationary device too. A desktop or TV under a desk is often the real problem.
- Re-test RSSI and speed in the problem spot after each move.

## Rung 2: Band

- **5 GHz:** faster, less crowded, shorter range. Default for laptops, phones, TVs and consoles.
- **6 GHz (Wi-Fi 6E/7):** cleanest band, shortest range, poor through walls. Great for the same room or one wall away.
- **2.4 GHz:** longest range, slowest, most interference. Leave it for IoT and far-away devices.

Band steering (one SSID for all bands) works well on most modern routers. If a specific device keeps landing on 2.4 GHz near the router, either tune band steering thresholds or, as a test, create a temporary 5 GHz-only SSID. Remove temporary SSIDs afterward so they do not become forgotten attack surface.

## Rung 3: Channel and width

**2.4 GHz**
- Only channels 1, 6 or 11 (in North America). Others overlap two of those and make things worse.
- 20 MHz width. 40 MHz on 2.4 GHz hurts everyone, including the user.
- Pick whichever of 1/6/11 has the fewest strong neighbors. Auto channel is fine on good routers; fix it manually if auto keeps hopping.

**5 GHz**
- 80 MHz width is the practical default. 160 MHz only when neighbors are few and clients support it.
- Non-DFS channels (36 to 48, 149 to 165 in North America) are safest. DFS channels (52 to 144) are often cleaner but the router must vacate them when it detects radar, causing a brief drop. If drops are random and short, try a non-DFS channel.

**6 GHz:** usually auto is fine; it is rarely congested.

Tools: the router's own site survey, or a reputable Wi-Fi analyzer (on macOS, Wireless Diagnostics > Window > Scan; on Windows, `netsh wlan show networks mode=bssid`; on Linux, `nmcli dev wifi list`). Only observe; never interact with neighboring networks.

## Rung 4: Router settings

- **Firmware:** update from the vendor's updater. Turn on automatic updates if the router supports it. A router that no longer receives security updates is a replacement candidate on security grounds alone.
- **SQM / Smart QoS:** the fix for lag during uploads and downloads (bufferbloat). Set bandwidth to about 85 to 95 percent of measured wired speed. Re-run the bufferbloat test.
- **Turn off what is not used:** WPS (always off), UPnP (off unless a specific need is confirmed, see network-security.md), remote management, legacy 802.11b rates, unused guest networks, unused USB file sharing.
- **Security mode:** WPA3-Personal, or WPA2/WPA3 transitional mode if older devices need it. Never WEP, WPA (TKIP) or open networks.
- **Client roaming (802.11k/v/r):** helps in mesh setups. If an old device refuses to connect after enabling 802.11r, turn r off rather than downgrading security.
- **DHCP reservations** for printers, NAS and anything other devices need to find.
- **Reboot:** fine as a quick test. If the router needs regular reboots to work, that is a symptom of failing hardware or firmware, not a fix.

## Rung 5: Wired backhaul to another access point

- Best: Ethernet run to a second access point or mesh node, in "access point" or "wired backhaul" mode, not as a second router (avoid double NAT).
- If Ethernet is impossible: MoCA over existing coax (very reliable) or a good powerline kit (variable, test it). Both should be encrypted with their own pairing button or key.
- Use the same SSID and password across access points so devices roam.
- Place the second access point where the signal from the first is still fair (around -65 dBm) for wireless-backhaul mesh, or anywhere it is needed for wired backhaul.

## Rung 6: New hardware

Only after rungs 1 to 5, and only for a reason the earlier steps proved. See router-buying.md.

## Client-side fixes worth checking along the way

- Update the device's OS and Wi-Fi drivers (Windows laptops especially).
- Disable aggressive Wi-Fi power saving on desktops and laptops that drop off.
- Forget and rejoin the network after changing security modes.
- Private / random MAC addresses (iOS, Android, Windows, macOS) can break DHCP reservations and parental controls. Turn them off per-network only on the home network if a reservation is needed; leave them on for public networks.
