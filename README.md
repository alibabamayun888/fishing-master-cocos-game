<div align="center">

<p align="center">
  <img src=".github/assets/social-preview.png" alt="捕鱼掌门人 Fishing Master 宣传图" width="100%" />
</p>

# 捕鱼掌门人｜弹头捕鱼游戏源码与 RPG 玩法｜Cocos2d-x + Lua + C++/Python

**捕鱼掌门人（Fishing Master）— 带 RPG 深度的街机捕鱼游戏源码 · Cocos2d-x + Lua 客户端 · C++ SProxy / Python / Node.js 服务端 · 7 大玩法系统 · MIT License（开源部分）**

[在线文档站](https://alibabamayun888.github.io/fishing-master-cocos-game/) · [功能与能力](https://alibabamayun888.github.io/fishing-master-cocos-game/features.html) · [架构与目录](https://alibabamayun888.github.io/fishing-master-cocos-game/architecture.html) · [部署与构建](https://alibabamayun888.github.io/fishing-master-cocos-game/deployment.html) · [常见问题](https://alibabamayun888.github.io/fishing-master-cocos-game/faq.html)

[![GitHub stars](https://img.shields.io/github/stars/alibabamayun888/fishing-master-cocos-game?style=for-the-badge)](https://github.com/alibabamayun888/fishing-master-cocos-game/stargazers)
[![GitHub forks](https://img.shields.io/github/forks/alibabamayun888/fishing-master-cocos-game?style=for-the-badge)](https://github.com/alibabamayun888/fishing-master-cocos-game/network/members)
[![GitHub issues](https://img.shields.io/github/issues/alibabamayun888/fishing-master-cocos-game?style=for-the-badge)](https://github.com/alibabamayun888/fishing-master-cocos-game/issues)
[![License](https://img.shields.io/github/license/alibabamayun888/fishing-master-cocos-game?style=for-the-badge)](https://github.com/alibabamayun888/fishing-master-cocos-game/blob/main/LICENSE)
[![Site](https://img.shields.io/badge/site-online-0284c7?style=for-the-badge)](https://alibabamayun888.github.io/fishing-master-cocos-game/)

</div>

---

简体中文 | [繁體中文](README.zh-TW.md) | [English](README.en.md) | [项目主页](https://alibabamayun888.github.io/fishing-master-cocos-game/)

---

## 这是什么

**捕鱼掌门人（Fishing Master）** 是一套**功能深度超过普通街机捕鱼手游**的项目工程与服务端架构实现。

除了多鱼场爆金捕鱼外，体系还融合了 **锻造、公会、宠物** 三大 RPG 核心系统，形成“**打鱼爆金 → 锻造强化 → 公会社交 → 宠物养成与乱斗**”的完整长线循环。

适合：
- 想打造**玩法更有深度**、留存更高的捕鱼类手游团队
- 需要**公会 / 宠物乱斗 / 锻造 / 特色房间**等复合玩法的项目
- 研究 **Cocos2d-x + Lua 热更子游戏框架** 与 **C++ SProxy + 嵌入式 Python 服务端引擎** 的开发者

> **开源范围说明（请先读）**
> 本仓库当前以 [MIT License](LICENSE) 开源的是**客户端子游戏与视图模块源码（`GameEntry.lua`、`_init.lua`、`view/`、`utils/`）、C++ SProxy + 嵌入式 Python 业务调度核心（`main.cpp`、`svc.cpp`、`sproxy.h`、`processor.h`、`pythonengine.cpp`、`admin_commands.cpp` 等）以及产品截图与文档站点**。
> 完整商业发行包（全套捕鱼客户端工程、完整 Twisted/Node.js 服务端脚本、数据库结构 `db_dump.sql`、运营后台、部署工具与预构建试玩 APK）包含在商业授权版本中，见 [商业授权说明](COMMERCIAL-LICENSE.md)。

---

## 在线文档

| 页面 | 内容 |
| --- | --- |
| [首页](https://alibabamayun888.github.io/fishing-master-cocos-game/) | 项目总览、开源范围、模块速览、界面截图、常见问题 |
| [功能与能力](https://alibabamayun888.github.io/fishing-master-cocos-game/features.html) | 开源代码切片与完整商业版 7 大系统能力逐项对照 |
| [架构与目录](https://alibabamayun888.github.io/fishing-master-cocos-game/architecture.html) | C++ + Python 嵌入引擎、Lua 子游戏热更机制与目录布局 |
| [部署与构建](https://alibabamayun888.github.io/fishing-master-cocos-game/deployment.html) | PyPy / Twisted / MySQL / Redis 环境与 Android NDK 构建步骤 |
| [常见问题](https://alibabamayun888.github.io/fishing-master-cocos-game/faq.html) | 开源范围、许可协议、二次开发与商业授权说明 |

---

## 核心代码模块（仓库真实文件）

| 模块 | 代码位置 | 说明 |
| --- | --- | --- |
| 服务主入口 | `main.cpp` / `svc.cpp` / `svc.h` | 守护进程启动、`SIGUSR1` 配置热重载、`SIGTERM` 优雅退出与 zlib 压缩校验 |
| 网络与请求调度 | `sproxy.h` / `processor.h` | SProxy 代理核心、多线程任务队列（`ThreadDataType`）与 `CmdMap` 命令路由 |
| C++ 嵌入 Python 引擎 | `pythonengine.cpp` / `pythonengine.h` / `pyinterface.h` / `pyutil.h` | 封装 `Cpp2PythonContext`，将登录、登出、协议指令、定时器与热更事件分发给 Python 脚本 |
| 运维管理命令 | `admin_commands.cpp` / `admin_commands.h` / `config.h` | 在线 `reload_conf` 配置重载、`stats` 运行状态统计与脚本路径宏定义 |
| 客户端子游戏入口 | `GameEntry.lua` / `_init.lua` | 子游戏插件注册、炮台/金币门槛校验（`checkLimit`）与 CDN 热更压缩包下载（`download`） |
| 视图与算法模块 | `view/` / `utils/Solution.lua` | 大厅背景、菜单交互、赔率与收益展示、规则与设置面板及连线结算逻辑 |

---

## 7 大玩法系统（完整商业版）

| 系统 | 说明 |
| --- | --- |
| **捕鱼** | 深海巨兽、幽灵船长、海妖漩涡等多倍率鱼场（1–10000 倍），支持锁定、狂暴（X2/X4）、冰冻、核弹、号角与神灯技能，含奖金鱼奖池 |
| **锻造** | 装备锻造、强化、进阶，提供属性与打鱼收益加成 |
| **炮台** | 多套炫酷炮台皮肤与阵法光环，独立升级路线 |
| **背包** | 弹头、钻石、魔晶、装备、材料统一管理与使用 |
| **兑换** | 魔晶 / 积分 / 勋章兑换金币、弹头或实物话费奖励 |
| **公会** | 创建 / 加入公会、公会排行榜、公会任务与公会红包 |
| **宠物** | 犬小八、孙大圣、貔貅龙等宠物培养、随行出战、每日单炸 / 七日累炸宠物乱斗与排行积分奖励 |

### 大厅与特色房间功能

- **基础大厅**：VIP 特权、月卡、商城、在线客服、活动中心、7 日/累计签到奖励、邀请码、首次修改昵称奖励、排行榜、跑马灯公告
- **特色玩法合集**：弹头夺宝、海魔来袭（Boss 挑战与魔晶排行）、三国征战（玉石房间）、宝石迷城、水浒传、百人拼十（玉石房间）、王者战纪

---

## 技术栈

| 层 | 技术 |
| --- | --- |
| 客户端 | Cocos2d-x + Lua + Cocos Studio（`.csb` 界面）+ Spine 骨骼动画 |
| 服务端 | C++（SProxy / Processor 核心）+ Python 2.7（Twisted / PyPy）+ Node.js |
| 数据库 | MySQL + Redis |
| 构建 | Android NDK + Ant |

---

## 目录结构

```text
fishing-master-cocos-game/
├── main.cpp / svc.cpp / svc.h                 # C++ 服务进程入口与信号热更新管理
├── sproxy.h / processor.h                     # 网络代理与多线程命令分发
├── pythonengine.cpp / .h / pyinterface.h / pyutil.h  # C++ <-> Python 业务脚本桥接引擎
├── admin_commands.cpp / .h / config.h         # 运维指令与脚本路径宏定义
├── GameEntry.lua / _init.lua                  # Cocos Lua 子游戏入口、CDN 热更与准入校验
├── utils/Solution.lua                         # 特色子游戏配置与结算工具
├── view/                                      # 大厅背景、主界面、菜单、收益、规则与设置 UI
├── .github/assets/social-preview.png          # GitHub 仓库宣传预览图（1280x640）
├── .github/workflows/                         # CI 校验与 GitHub Pages 自动部署
├── docs/                                      # 多语言静态文档站与产品截图（docs/assets/screenshots/）
├── COMMERCIAL-LICENSE.md                      # 商业授权与完整交付包说明
└── LICENSE                                    # MIT License（开源部分）
```

> 完整商业版额外包含完整 `client/`、`server/`、`database/db_dump.sql`、`deployment/`、`tools/` 与预构建试玩 APK。

---

## 快速开始（完整部署参考）

### 前提

建议先通过预构建 APK 试玩确认玩法与界面效果，再部署完整服务端与客户端源码。

### 服务端（PyPy + MySQL + Redis）

```bash
# 1. 安装 PyPy 运行时
cd /opt && tar xjf pypy2-v7.3.0-linux64.tar.bz2
ln -s /opt/pypy/bin/pypy /usr/local/bin/pypy

# 2. 安装 Python 依赖
export PYTHONPATH=/opt/pypy/site-packages
pypy -m pip install twisted pymysql redis python-dateutil msgpack ujson cffi psutil six

# 3. 导入数据库
mysql -uroot -p -e "CREATE DATABASE fishing DEFAULT CHARSET utf8mb4;"
mysql -uroot -p fishing < database/db_dump.sql

# 4. 启动 Redis 与游戏服
redis-server --port 6379 --daemonize yes
cd server/run && redis-cli set 'freetime:server' "$(cat out.server.json)"
bash bin/script/start_auto.sh
```

### 客户端构建（Android NDK + Ant）

```bash
# 修改服务器连接地址
vim client/.../config/server.json

# NDK 编译 SO 库
ndk-build -j4

# Ant 打包输出 bin/fish-debug.apk
ant debug
```

详见[部署与构建文档](https://alibabamayun888.github.io/fishing-master-cocos-game/deployment.html)。

---

## 📱 产品截图预览

<table>
  <tr>
    <td><img src="docs/assets/screenshots/3333.png" alt="捕鱼掌门人主大厅界面：魔力场、经典模式、锻造、背包、公会与宠物入口" width="380"><br/><sub>游戏主大厅（魔力场 / 经典模式 / 7 大系统入口）</sub></td>
    <td><img src="docs/assets/screenshots/5555.png" alt="捕鱼掌门人渔场选择界面：深海巨兽、幽灵船长、海妖漩涡" width="380"><br/><sub>多倍率渔场选择（1-10000 倍 · 支持选座）</sub></td>
  </tr>
  <tr>
    <td><img src="docs/assets/screenshots/9999.png" alt="捕鱼实战界面：鱼阵、锁定攻击、X2/X4 狂暴、弹头与冰冻技能" width="380"><br/><sub>捕鱼实战（锁定 / 狂暴 / 弹头 / 冰冻 / 宠物随行）</sub></td>
    <td><img src="docs/assets/screenshots/88888.png" alt="捕鱼击杀爆金打击特效" width="380"><br/><sub>高倍 BOSS 击杀与炮台光环特效</sub></td>
  </tr>
  <tr>
    <td><img src="docs/assets/screenshots/0000000.png" alt="捕鱼大奖爆金结算特效：135000 金币喷涌" width="380"><br/><sub>爆金大奖特效（奖金鱼奖池 & 新手任务）</sub></td>
    <td><img src="docs/assets/screenshots/4444.png" alt="海魔来袭活动与魔晶兑换界面" width="380"><br/><sub>海魔来袭（魔晶兑换核弹金币 & 排行）</sub></td>
  </tr>
  <tr>
    <td><img src="docs/assets/screenshots/6666.png" alt="宠物乱斗界面：犬小八、孙大圣、貔貅龙排行" width="380"><br/><sub>宠物乱斗（每日单炸 / 七日累炸 & 排行奖励）</sub></td>
    <td><img src="docs/assets/screenshots/2222.png" alt="每日签到奖励与累计签到界面" width="380"><br/><sub>每日签到（连续 7 天 & 累计签到开话费弹头）</sub></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><img src="docs/assets/screenshots/77777.png" alt="特色玩法房间合集：弹头夺宝、三国征战、宝石迷城、水浒传、百人拼十、王者战纪" width="460"><br/><sub>特色玩法合集（弹头夺宝 / 玉石房间 / 水浒传 / 百人拼十）</sub></td>
  </tr>
</table>

---

## 联系方式与商业合作

完整未加密源码、数据库与运营后台、预构建试玩 APK、商业部署授权及定制开发，请通过以下方式联系：

- Telegram：[@alibabama401](https://t.me/alibabama401)
- Email：<ttpoker40@gmail.com>
- GitHub：[@alibabamayun888](https://github.com/alibabamayun888)

---

## 许可与合规

本仓库开源部分代码以 [MIT License](LICENSE) 发布，可自由用于学习、研究与二次开发；完整商业工程见 [COMMERCIAL-LICENSE.md](COMMERCIAL-LICENSE.md)。商业部署前请自行确认所在地区关于网络游戏版号、虚拟货币兑换、支付结算与未成年人防沉迷的合规要求。

---

## 相关链接

- [捕鱼掌门人文档站](https://alibabamayun888.github.io/fishing-master-cocos-game/)
- [提交问题与建议（Issues）](https://github.com/alibabamayun888/fishing-master-cocos-game/issues)
