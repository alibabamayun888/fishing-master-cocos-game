<div align="center">

<p align="center">
  <img src=".github/assets/social-preview.png" alt="Fishing Master Banner" width="100%" />
</p>

# Fishing Master — Cocos2d-x + Lua Arcade Fishing Game Source Code with RPG Systems

**Arcade fishing game source code with RPG depth · Cocos2d-x + Lua client · C++ SProxy / Python / Node.js server · 7 core gameplay systems · MIT License (open slice)**

[Live docs site](https://alibabamayun888.github.io/fishing-master-cocos-game/en/) · [Features](https://alibabamayun888.github.io/fishing-master-cocos-game/features.html) · [Architecture](https://alibabamayun888.github.io/fishing-master-cocos-game/architecture.html) · [Deployment](https://alibabamayun888.github.io/fishing-master-cocos-game/deployment.html) · [FAQ](https://alibabamayun888.github.io/fishing-master-cocos-game/faq.html)

[![GitHub stars](https://img.shields.io/github/stars/alibabamayun888/fishing-master-cocos-game?style=for-the-badge)](https://github.com/alibabamayun888/fishing-master-cocos-game/stargazers)
[![GitHub forks](https://img.shields.io/github/forks/alibabamayun888/fishing-master-cocos-game?style=for-the-badge)](https://github.com/alibabamayun888/fishing-master-cocos-game/network/members)
[![GitHub issues](https://img.shields.io/github/issues/alibabamayun888/fishing-master-cocos-game?style=for-the-badge)](https://github.com/alibabamayun888/fishing-master-cocos-game/issues)
[![License](https://img.shields.io/github/license/alibabamayun888/fishing-master-cocos-game?style=for-the-badge)](https://github.com/alibabamayun888/fishing-master-cocos-game/blob/main/LICENSE)
[![Site](https://img.shields.io/badge/site-online-0284c7?style=for-the-badge)](https://alibabamayun888.github.io/fishing-master-cocos-game/en/)

</div>

---

[简体中文](README.md) | [繁體中文](README.zh-TW.md) | English | [Docs site](https://alibabamayun888.github.io/fishing-master-cocos-game/en/)

---

## Overview

**Fishing Master** is an arcade fishing mobile game project with deep RPG progression systems.

Beyond multi-room arcade fishing, it integrates **Forging, Guilds, and Pets** into a cohesive long-term progression loop: **Catch fish for coins → Forge & upgrade gear → Join guild events → Raise pets for Pet Brawl**.

Ideal for:
- Teams building an arcade fishing mobile game with stronger retention and deeper RPG progression
- Projects that require guild systems, pet battles, equipment forging, and themed mini-game rooms
- Developers studying **Cocos2d-x + Lua hot-update subgame architecture** and **C++ SProxy + embedded Python server engines**

> **Open-source scope (please read)**
> The files published here under the [MIT License](LICENSE) cover the **client subgame & UI view modules (`GameEntry.lua`, `_init.lua`, `view/`, `utils/`), the C++ SProxy + embedded Python dispatch engine (`main.cpp`, `svc.cpp`, `sproxy.h`, `processor.h`, `pythonengine.cpp`, `admin_commands.cpp`), plus screenshots and the documentation site**.
> The complete commercial bundle (full Cocos client project, full Twisted/Node.js server scripts, `db_dump.sql`, admin dashboard, deployment scripts, and prebuilt demo APK) is distributed under commercial licensing — see [COMMERCIAL-LICENSE.md](COMMERCIAL-LICENSE.md).

---

## Live documentation

| Page | Contents |
| --- | --- |
| [Home](https://alibabamayun888.github.io/fishing-master-cocos-game/en/) | Overview, scope, module map, screenshots, FAQ |
| [Features](https://alibabamayun888.github.io/fishing-master-cocos-game/features.html) | Open-source slice vs. full commercial 7-system matrix |
| [Architecture](https://alibabamayun888.github.io/fishing-master-cocos-game/architecture.html) | C++ + Python engine bridge, Lua subgame hot-update & layout |
| [Deployment](https://alibabamayun888.github.io/fishing-master-cocos-game/deployment.html) | PyPy / Twisted / MySQL / Redis setup & Android NDK build |
| [FAQ](https://alibabamayun888.github.io/fishing-master-cocos-game/en/faq.html) | Scope, licensing, second development & commercial terms |

---

## Core modules in this repository

| Module | Files | Responsibility |
| --- | --- | --- |
| Service entry | `main.cpp` / `svc.cpp` / `svc.h` | Daemon startup, `SIGUSR1` hot reload, `SIGTERM` graceful shutdown, zlib compression test |
| Network & dispatch | `sproxy.h` / `processor.h` | SProxy core, multi-threaded task queue (`ThreadDataType`), and `CmdMap` command routing |
| C++ / Python bridge | `pythonengine.cpp` / `pythonengine.h` / `pyinterface.h` / `pyutil.h` | `Cpp2PythonContext` routing login, logout, commands, timers, and reload events into Python |
| Admin commands | `admin_commands.cpp` / `admin_commands.h` / `config.h` | Runtime `reload_conf`, `stats` reporting, and script path definitions |
| Lua subgame entry | `GameEntry.lua` / `_init.lua` | Subgame registration, cannon/coin gate checks (`checkLimit`), and CDN package updates |
| Views & helpers | `view/` / `utils/Solution.lua` | Lobby background, menu controls, payout/profit UI, rules, settings, and line settlement logic |

---

## 7 Core Gameplay Systems (Full Commercial Build)

| System | Description |
| --- | --- |
| **Fishing** | Multi-tier fishing grounds (1–10,000x cannon multipliers), Lock-on, Rage (X2/X4), Freeze, Warhead, Horn, Lamp skills & Jackpot fish pools |
| **Forging** | Equipment forging, enhancement, and tier upgrades boosting fishing yield |
| **Cannons** | Multiple turret skins and aura effects with independent upgrade paths |
| **Inventory** | Unified management for warheads, diamonds, magic crystals, gear, and materials |
| **Exchange** | Redeem crystals/medals for coins, warheads, or reward items |
| **Guilds** | Guild creation/joining, rankings, guild quests, and guild red packets |
| **Pets** | Companion pets (e.g., Shiba, Monkey King, Pixiu Dragon), battle buffs, and Daily/7-Day Pet Brawl leaderboards |

### Lobby & Special Rooms

- **Lobby features**: VIP tiers, monthly pass, shop, customer support, events, 7-day & cumulative check-in, invite codes, first-rename bonus, leaderboards, marquee announcements
- **Featured modes**: Warhead Treasure, Sea Demon Invasion, Three Kingdoms (Jade Room), Gem Maze, Water Margin (`shz`), Hundred-Player Bull-Bull (Jade Room), King's Chronicle

---

## Tech Stack

| Layer | Technology |
| --- | --- |
| Client | Cocos2d-x + Lua + Cocos Studio (`.csb`) + Spine animations |
| Server | C++ (SProxy / Processor) + Python 2.7 (Twisted / PyPy) + Node.js |
| Database | MySQL + Redis |
| Build | Android NDK + Ant |

---

## Quick Start (Full Build Reference)

### Server (PyPy + MySQL + Redis)

```bash
cd /opt && tar xjf pypy2-v7.3.0-linux64.tar.bz2
ln -s /opt/pypy/bin/pypy /usr/local/bin/pypy

export PYTHONPATH=/opt/pypy/site-packages
pypy -m pip install twisted pymysql redis python-dateutil msgpack ujson cffi psutil six

mysql -uroot -p -e "CREATE DATABASE fishing DEFAULT CHARSET utf8mb4;"
mysql -uroot -p fishing < database/db_dump.sql

redis-server --port 6379 --daemonize yes
cd server/run && redis-cli set 'freetime:server' "$(cat out.server.json)"
bash bin/script/start_auto.sh
```

### Client Build (Android NDK + Ant)

```bash
vim client/.../config/server.json
ndk-build -j4
ant debug
# Output: bin/fish-debug.apk
```

---

## 📱 Product Screenshots

<table>
  <tr>
    <td><img src="docs/assets/screenshots/3333.png" alt="Fishing Master Main Lobby" width="380"><br/><sub>Main Lobby &amp; 7 Core System Navigation</sub></td>
    <td><img src="docs/assets/screenshots/5555.png" alt="Fishing Grounds Selection" width="380"><br/><sub>Fishing Grounds (1-10,000x &amp; Seat Selection)</sub></td>
  </tr>
  <tr>
    <td><img src="docs/assets/screenshots/9999.png" alt="Arcade Fishing Combat" width="380"><br/><sub>Live Fishing Combat (Lock-on / Rage / Warhead / Pet)</sub></td>
    <td><img src="docs/assets/screenshots/88888.png" alt="Boss Hit Effects" width="380"><br/><sub>Golden Boss Hit &amp; Turret Aura Effects</sub></td>
  </tr>
  <tr>
    <td><img src="docs/assets/screenshots/0000000.png" alt="Big Win Jackpot" width="380"><br/><sub>Big Win Coin Fountain &amp; Prize Fish Pool</sub></td>
    <td><img src="docs/assets/screenshots/4444.png" alt="Sea Demon Invasion Event" width="380"><br/><sub>Sea Demon Invasion &amp; Crystal Exchange</sub></td>
  </tr>
  <tr>
    <td><img src="docs/assets/screenshots/6666.png" alt="Pet Brawl Leaderboard" width="380"><br/><sub>Pet Brawl (Daily &amp; 7-Day Rankings)</sub></td>
    <td><img src="docs/assets/screenshots/2222.png" alt="Daily Check-in Rewards" width="380"><br/><sub>Daily &amp; Cumulative Check-in Rewards</sub></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><img src="docs/assets/screenshots/77777.png" alt="Featured Mini-Game Rooms" width="460"><br/><sub>Featured Rooms (Warhead Treasure / Jade Rooms / Water Margin)</sub></td>
  </tr>
</table>

---

## Contact & Commercial Licensing

For full unencrypted source code, database & admin panel, prebuilt demo APK, commercial deployment licensing, or custom development:

- Telegram: [@alibabama401](https://t.me/alibabama401)
- Email: <ttpoker40@gmail.com>
- GitHub: [@alibabamayun888](https://github.com/alibabamayun888)

---

## License & Compliance

The open-source slice in this repository is licensed under the [MIT License](LICENSE). See [COMMERCIAL-LICENSE.md](COMMERCIAL-LICENSE.md) for full commercial terms. Before any commercial deployment, ensure compliance with applicable local regulations covering online gaming, virtual currency exchange, payments, and minor protection.
