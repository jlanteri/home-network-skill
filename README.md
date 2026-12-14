# Home Network Skill

A Claude skill for troubleshooting and hardening home and small-office networks, written from the point of view of a senior network security engineer.

It makes Claude **find the failing layer before recommending any fix or purchase**, apply changes safely, and keep security part of every answer.

*Last reviewed: December 2026. Wi-Fi standards, firmware behavior and product advice date quickly, so check anything time-sensitive before relying on it.*

## What it does

- **Locates the problem layer:** device, Wi-Fi, router/LAN, or ISP, using tests rather than guesses. The pivotal test is a wired speed test at the router.
- **Climbs a fix ladder in order:** placement, band, channel, router settings, wired backhaul, and only then new hardware. "Buy nothing" is a valid answer.
- **Follows safe change practice:** read-only diagnosis first, config backup before changes, one change at a time, a rollback path, and vendor-only firmware.
- **Applies a security baseline:** admin hardening, firmware lifecycle, WPA3, segmentation, UPnP and port-forwarding hygiene, DNS, and a response plan for a suspected compromise.
- **Respects boundaries:** only networks you own or administer, local subnet only, and no Wi-Fi attacks of any kind.
- **Treats network data as sensitive:** no MAC addresses, Wi-Fi names, or topology in shared reports or long-lived notes.

## Repository layout

```
home-network/                  The skill (install this folder)
  SKILL.md                     Core logic, boundaries and output shape
  references/
    diagnostics.md             Commands per OS and how to read the numbers
    wifi-tuning.md             The free fixes, in order
    router-buying.md           What to buy, and when not to
    connecting-machines.md     File, screen and printer sharing, safely
    network-security.md        Hardening checklist and incident steps
tools/
  netcheck.sh                  Read-only macOS network health and exposure check
```

## Installing the skill

- **Claude Code:** copy the `home-network` folder into `~/.claude/skills/` (all projects) or `.claude/skills/` inside a project.
- **Claude apps:** zip the `home-network` folder and add it as a skill, following Claude's current documentation for custom skills.

Then ask Claude about slow Wi-Fi, dead zones, lag, router or mesh purchases, sharing between machines, or hardening your network.

## netcheck.sh (macOS)

A read-only check that uses only built-in macOS tools. No `sudo`, no installs, and no settings are changed.

```bash
bash netcheck.sh
```

It reports interfaces, Wi-Fi link quality, DNS, double NAT, latency and loss, speed and responsiveness (`networkQuality`), the Mac's firewall and listening services, devices on your local /24, a short list of risky open ports on those devices, and pending macOS updates. The report is saved to `~/Desktop/netcheck-report.txt`, with MAC addresses partly redacted and no Wi-Fi name.

**Treat the report as private.** It describes your network. Don't commit it to this or any repository.

## Use responsibly

- Run the skill's advice and `netcheck.sh` **only on networks you own or are authorized to administer.**
- Back up router and switch configurations before changing them, and make changes over a wired connection.
- Everything here is provided **as is, without warranty**. You are responsible for changes you make to your equipment.

## Credits

The overall structure (a decision-logic SKILL.md with five reference files) and several core principles, including locating the failing layer before buying hardware and limiting work to networks the user administers, were inspired by the `home-network` skill in [xiaolai/mac-it-guy-pro](https://github.com/xiaolai/mac-it-guy-pro). The text in this repository is original.

## License

MIT. See [LICENSE](LICENSE).
