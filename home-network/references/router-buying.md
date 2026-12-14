# Router and mesh buying: what to buy and when not to

## First, do not buy anything if

- Wired at the router is already slow. A new router will not fix the ISP.
- Wi-Fi next to the router is fine and only one far room is bad. One access point or mesh node, ideally wired, fixes that for less money.
- Only one device is slow. Fix or replace the device.
- The router is less than about four years old, still gets firmware updates and the free fixes were not tried.

Say "buy nothing" out loud when it is true.

## Good reasons to buy

- The router no longer receives security updates (end of life). This alone is enough.
- It cannot route the plan speed (for example a 1 Gbps plan and the wired test tops out at 300 to 500 Mbps on a healthy line).
- It lacks a feature the diagnosis proved is needed: SQM for bufferbloat, wired backhaul support, WPA3, VLANs or a proper guest network for IoT isolation.
- Coverage needs more than one access point and the current one cannot form a mesh.

## What to look for

| Need | Baseline |
|---|---|
| Wi-Fi standard | Wi-Fi 6 minimum. 6E or 7 only if the main client devices support it |
| Security | WPA3, automatic firmware updates, a published support lifetime from the vendor, no mandatory cloud account if the user objects to it |
| Ports | WAN port at or above plan speed (2.5 GbE for multi-gig plans). Enough LAN ports or plan a switch |
| Multi-AP | Wired backhaul support. Same vendor across nodes |
| Isolation | Guest network that is truly isolated from the main LAN, ideally VLAN support |
| Performance | SQM / smart QoS for latency-sensitive homes (calls, gaming) |

## Topology guidance

- **One router plus wired access points** beats one huge router for any home with multiple floors or thick walls.
- **Wired-backhaul mesh** is the best consumer option. Wireless-backhaul mesh is acceptable with a dedicated backhaul radio (tri-band) and nodes placed in fair signal.
- **Extenders / repeaters:** last resort.
- **ISP gateway:** if the ISP's combo box must stay, put it in bridge mode or IP passthrough and turn off its Wi-Fi so there is one router and one Wi-Fi system. If bridge mode is not available, ask the ISP for a plain modem or ONT handoff.
- **Prosumer gear** (business-class access points, separate firewall): appropriate for technical users who will maintain it. Do not push it on someone who wants "set and forget."

## Before buying, check

- Plan speed and connection type (cable, fiber, DSL, fixed wireless, 5G).
- Square footage, floors, wall materials, and where Ethernet or coax already runs.
- Number and type of devices, including IoT.
- Whether the user wants app-based management or a web interface, and how they feel about cloud accounts.

## Avoid recommending

- Routers from vendors with a poor patch record or no stated support period.
- Secondhand routers of unknown history without a factory reset and firmware reflash from the vendor.
- Third-party firmware for non-technical users. It can be excellent but shifts patching responsibility to the user.

Give the category and features, then a couple of reputable current examples only if the user asks. Check current models and pricing rather than relying on memory, since the market changes quickly.
