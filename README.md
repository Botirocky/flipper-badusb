# flipper-badusb

BadUSB-scriptek Flipper Zeróhoz (Momentum firmware), a saját gépem gyorsindítóinak: a Flipper billentyűzetként nyit egy terminált, és beír egy parancsot.

Cél: CachyOS + Hyprland, a kitty terminál `CTRL+ALT+T`-re nyílik, a billentyűzetkiosztás magyar.

| Script | Mit csinál |
|---|---|
| `terminal.txt` | terminál megnyitása |
| `halo-szkenneles.txt` | élő eszközök a helyi hálón: `nmap -sn 192.168.1.0/24` |
| `tplink-szkenneles.txt` | a TP-Link AP portjai és szolgáltatásai: `nmap -sV 192.168.1.191` |
| `router-ping.txt` | router, TP-Link AP és internet ping |
| `park-allapot.txt` | a Pi és a nagy gép állapota: `picloud --all` |
| `rendszer-info.txt` | `fastfetch`, `uptime`, lemezhely |
| `shade.txt` | a Shade böngésző indítása |
| `park-top.txt` | park-top műszerfal (Pi + nagy gép) |
| `halokoveto.txt` | hálózati forgalom-követő |
| `tailscale.txt` | Tailscale-gépek állapota |
| `portok.txt` | a laptop nyitott portjai |
| `wifi.txt` | környező wifik jelerősséggel |
| `frissites.txt` | rendszerfrissítés (jelszót kér) |
| `biztonsagi-audit.txt` | Lynis biztonsági audit (jelszót kér) |
| `docker.txt` | Docker-konténerek |
| `btop.txt` | erőforrás-figyelő |
| `zene.txt` | zenelejátszó |
| `kovacs.txt` | Kovács kódoló agent |
| `botirocky-ai.txt` | Botirocky AI |
| `ip.txt` | helyi címek és a kifelé látszó IP (Mullvad-ellenőrzéssel) |

## Telepítés

Flipper USB-n, majd:

    ./telepit.sh

A scriptek a `/ext/badusb/botirocky/` mappába kerülnek. Firmware-mappa a `storage.py`-hoz: `FW=~/Momentum-Firmware` (alapértelmezett). USB nélkül: másold a `badusb/*.txt` fájlokat az SD-kártyára kézzel.

## Használat

1. Flipperen: Bad USB → `botirocky` → script
2. Első alkalommal: Config → Keyboard layout → **hu-HU** (különben a `-`, `/`, `y`/`z` rossz lesz)
3. Csatlakoztasd a géphez, és indítsd

Más IP-hez vagy terminálhoz írd át a `.txt` fájlokat: a terminált a `CTRL-ALT t` sor nyitja, a parancs a `STRINGLN` után van.

Csak a saját gépeden használd.
