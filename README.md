# 捕鱼掌门人｜弹头捕鱼游戏源码与 RPG 玩法｜Cocos2d-x + Lua + Python

**捕鱼掌门人（Fishing Master）** — 带 RPG 深度的街机捕鱼游戏源码。Cocos2d-x + Lua 客户端，Python/Node.js 服务端，含运营后台与数据库。7 大玩法系统：捕鱼、锻造、炮台、背包、兑换、公会、宠物。附完整部署文档与预构建 APK。

**Fishing Master** — An arcade fishing game source code with RPG depth. Cocos2d-x + Lua client, Python/Node.js server, admin panel and database. 7 systems: fishing, forging, cannon, inventory, exchange, guild, pets.

简体中文 | [繁體中文](README.zh-TW.md) | [English](README.en.md) | [项目主页](https://alibabamayun888.github.io/fishing-master-cocos-game/)

这是什么 · 7 大玩法 · 技术栈 · 快速开始 · [相关搜索](#相关搜索)

---

## 相关搜索

弹头捕鱼游戏源码 · 捕鱼游戏源码 · Cocos2d-x 捕鱼 · Lua 捕鱼游戏 · 捕鱼 RPG 源码 · 捕鱼锻造系统 · 捕鱼公会系统 · 捕鱼宠物系统 · 捕鱼运营后台 · 街机捕鱼平台源码
<h1 align="center">捕鱼掌门人 · Fishing Master</h1>

<p align="center">
  <b>带 RPG 深度的街机捕鱼游戏 · 完整源码</b><br/>
  Cocos2d-x + Lua 客户端 · Python/Node 服务端 · 运营后台 · 数据库
</p>

<p align="center">
  <img src="https://img.shields.io/badge/client-Cocos2d--x%20%2B%20Lua-blue" />
  <img src="https://img.shields.io/badge/server-Python%20%2B%20Node.js-green" />
  <img src="https://img.shields.io/badge/db-MySQL%20%2B%20Redis-orange" />
  <img src="https://img.shields.io/badge/platform-Android-lightgrey" />
  <img src="https://img.shields.io/badge/license-Commercial-red" />
</p>

---

## 这是什么

一套**功能深度超过普通捕鱼类手游**的完整源码。

除了基础捕鱼，还有 **锻造、公会、宠物** 三大 RPG 系统，形成"打鱼赚钱 → 锻造变强 → 公会社交 → 宠物养成"的完整循环。

适合：
- 想做**玩法更深**的捕鱼类手游的团队
- 需要公会/社交系统的项目
- 买来换皮二开的开发者

---

## 7 大玩法系统

| 系统 | 说明 |
|---|---|
| **捕鱼** | 多鱼场、炮台倍率切换、5 种技能（锁定/狂暴/冰冻/核弹/激光） |
| **锻造** | 装备锻造、强化、进阶，属性加成影响打鱼收益 |
| **炮台** | 多套炮台皮肤，独立升级路线 |
| **背包** | 道具、装备、材料管理 |
| **兑换** | 积分/勋章兑换实物或道具 |
| **公会** | 创建/加入、公会排行、公会任务、公会红包 |
| **宠物** | 宠物培养、出战、宠物乱斗、技能加成 |

---

## 大厅功能

VIP 系统、月卡、商城、客服、活动、签到、邀请码、首次改名奖励、排行榜、公告

---

## 技术栈

| 层 | 技术 |
|---|---|
| 客户端 | Cocos2d-x + Lua + Cocos Studio（csb 界面） |
| 服务端 | Python 2.7（Twisted）+ Node.js |
| 数据库 | MySQL + Redis |
| 构建 | Android NDK + Ant |

---

## 项目结构

```
├── client/                  客户端源码（Cocos Lua 工程）
├── server/                  服务端源码
├── build/                   构建产物
├── config/                  配置
├── deployment/              部署脚本
├── delivery/                交付包
├── docs/                    文档
├── tools/                   工具
└── 捕鱼掌门人-*.apk         预构建 APK（可直接试玩）
```

---

## 快速开始

### 前提

先安装预构建 APK 试玩，确认功能符合预期后再部署源码。

### 服务端

```bash
# 装 PyPy
cd /opt && tar xjf pypy2-v7.3.0-linux64.tar.bz2
ln -s /opt/pypy/bin/pypy /usr/local/bin/pypy

# 装依赖
export PYTHONPATH=/opt/pypy/site-packages
pypy -m pip install twisted pymysql redis python-dateutil msgpack ujson cffi psutil six

# 导入数据库
mysql -uroot -p -e "CREATE DATABASE fishing DEFAULT CHARSET utf8mb4;"
mysql -uroot -p fishing < database/db_dump.sql

# 启动 Redis + 游戏服
redis-server --port 6379 --daemonize yes
cd server/run && redis-cli set 'freetime:server' "$(cat out.server.json)"
bash bin/script/start_auto.sh
```

### 客户端构建

```bash
# 改服务器地址
vim client/.../config/server.json

# NDK 编译
ndk-build -j4

# 打包
ant debug
# 输出 bin/fish-debug.apk
```

---

## 部署文档

| 文档 | 内容 |
|---|---|
| `交付说明.md` | 交付内容总览 |
| `源码目录说明.md` | 各目录用途 |
| `docs/` | 详细部署文档 |

## 产品截图
<table>
  <tr><td><img src="docs/assets/screenshots/3333.png" alt="Cocos 捕鱼金币大厅界面" width="380"></td><td><img src="docs/assets/screenshots/4444.png" alt="Fishing Game 渔场选择界面" width="380"></td></tr>
  <tr><td><img src="docs/assets/screenshots/2222.png" alt="每日登录领奖界面" width="380"></td><td><img src="docs/assets/screenshots/6666.png" alt="每日乱斗界面" width="380"></td></tr>
  <tr><td><img src="docs/assets/screenshots/9999.png" alt="捕鱼游戏中界面" width="380"></td><td><img src="docs/assets/screenshots/88888.png" alt="Fish Shooter 捕鱼游戏中界面" width="380"></td></tr>
</table>


## 合作


- 邮箱：your@email.com
- 微信：your_wechat
