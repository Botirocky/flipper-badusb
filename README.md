# flipper-badusb

BadUSB scripts for Flipper Zero (Momentum firmware) that work as quick launchers on my own computer. The Flipper acts as a keyboard, opens a terminal and types a command.

Target: CachyOS + Hyprland, the kitty terminal opens with `CTRL+ALT+T`, and the keyboard layout is Hungarian.

| Script | What it does |
|---|---|
| `terminal.txt` | opens a terminal |
| `halo-szkenneles.txt` | live devices on the local network: `nmap -sn 192.168.1.0/24` |
| `tplink-szkenneles.txt` | ports and services of the TP-Link AP: `nmap -sV 192.168.1.191` |
| `router-ping.txt` | pings the router, the TP-Link AP and the internet |
| `park-allapot.txt` | status of the Pi and the big server: `picloud --all` |
| `rendszer-info.txt` | `fastfetch`, `uptime`, disk space |
| `shade.txt` | starts the Shade browser |
| `park-top.txt` | park-top dashboard (Pi + big server) |
| `halokoveto.txt` | network traffic monitor |
| `tailscale.txt` | status of Tailscale devices |
| `portok.txt` | open ports on the laptop |
| `wifi.txt` | nearby WiFi networks with signal strength |
| `frissites.txt` | system update (asks for the password) |
| `biztonsagi-audit.txt` | Lynis security audit (asks for the password) |
| `docker.txt` | Docker containers |
| `btop.txt` | resource monitor |
| `zene.txt` | music player |
| `kovacs.txt` | Kovács coding agent |
| `botirocky-ai.txt` | Botirocky AI |
| `ip.txt` | local addresses and the public IP (with a Mullvad check) |

## Install

Connect the Flipper over USB, then run:

    ./telepit.sh

The scripts go to `/ext/badusb/botirocky/`. The firmware folder for `storage.py` is `FW=~/Momentum-Firmware` (default). Without USB: copy the `badusb/*.txt` files to the SD card by hand.

## Usage

1. On the Flipper: Bad USB → `botirocky` → pick a script.
2. First time only: Config → Keyboard layout → **hu-HU** (otherwise `-`, `/` and `y`/`z` come out wrong).
3. Plug it into the computer and run it.

For another IP or terminal, edit the `.txt` files: the `CTRL-ALT t` line opens the terminal, and the command comes after `STRINGLN`.

Use it only on your own computer.
