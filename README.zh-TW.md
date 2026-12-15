<div align="center">

<p align="center">
  <img src=".github/assets/social-preview.png" alt="捕魚掌門人 Fishing Master 宣傳圖" width="100%" />
</p>

# 捕魚掌門人｜彈頭捕魚遊戲源碼與 RPG 玩法｜Cocos2d-x + Lua + C++/Python

**捕魚掌門人（Fishing Master）— 帶 RPG 深度的街機捕魚遊戲源碼 · Cocos2d-x + Lua 客戶端 · C++ SProxy / Python / Node.js 服務端 · 7 大玩法系統 · MIT License（開源部分）**

[線上文件站](https://alibabamayun888.github.io/fishing-master-cocos-game/zh-tw/) · [功能與能力](https://alibabamayun888.github.io/fishing-master-cocos-game/features.html) · [架構與目錄](https://alibabamayun888.github.io/fishing-master-cocos-game/architecture.html) · [部署與建置](https://alibabamayun888.github.io/fishing-master-cocos-game/deployment.html) · [常見問題](https://alibabamayun888.github.io/fishing-master-cocos-game/zh-tw/faq.html)

[![GitHub stars](https://img.shields.io/github/stars/alibabamayun888/fishing-master-cocos-game?style=for-the-badge)](https://github.com/alibabamayun888/fishing-master-cocos-game/stargazers)
[![GitHub forks](https://img.shields.io/github/forks/alibabamayun888/fishing-master-cocos-game?style=for-the-badge)](https://github.com/alibabamayun888/fishing-master-cocos-game/network/members)
[![GitHub issues](https://img.shields.io/github/issues/alibabamayun888/fishing-master-cocos-game?style=for-the-badge)](https://github.com/alibabamayun888/fishing-master-cocos-game/issues)
[![License](https://img.shields.io/github/license/alibabamayun888/fishing-master-cocos-game?style=for-the-badge)](https://github.com/alibabamayun888/fishing-master-cocos-game/blob/main/LICENSE)
[![Site](https://img.shields.io/badge/site-online-0284c7?style=for-the-badge)](https://alibabamayun888.github.io/fishing-master-cocos-game/zh-tw/)

</div>

---

[简体中文](README.md) | 繁體中文 | [English](README.en.md) | [專案主頁](https://alibabamayun888.github.io/fishing-master-cocos-game/zh-tw/)

---

## 這是什麼

**捕魚掌門人（Fishing Master）** 是一套**功能深度超過一般街機捕魚手遊**的完整遊戲專案與服務端架構實作。

除了多魚場爆金捕魚外，還整合了 **鍛造、公會、寵物** 三大 RPG 系統，形成「**打魚爆金 → 鍛造強化 → 公會社交 → 寵物養成與亂鬥**」的長線遊玩循環。

適合：
- 想打造**玩法更有深度**、留存率更高的捕魚類手遊團隊
- 需要**公會 / 寵物亂鬥 / 鍛造 / 特色房間**等複合系統的專案
- 研究 **Cocos2d-x + Lua 熱更子遊戲框架** 與 **C++ SProxy + 嵌入式 Python 服務端引擎** 的開發者

> **開源範圍說明（請先讀）**
> 本倉庫目前以 [MIT License](LICENSE) 開源的是**客戶端子遊戲與視圖模組源碼（`GameEntry.lua`、`_init.lua`、`view/`、`utils/`）、C++ SProxy + 嵌入式 Python 業務調度核心（`main.cpp`、`svc.cpp`、`sproxy.h`、`processor.h`、`pythonengine.cpp`、`admin_commands.cpp` 等）以及產品截圖與文件網站**。
> 完整商業發行包（全套捕魚客戶端工程、完整 Twisted/Node.js 服務端腳本、資料庫結構 `db_dump.sql`、營運後台、部署工具與預建置試玩 APK）包含在商業授權版本中，詳見 [商業授權說明](COMMERCIAL-LICENSE.md)。

---

## 線上文件

| 頁面 | 內容 |
| --- | --- |
| [首頁](https://alibabamayun888.github.io/fishing-master-cocos-game/zh-tw/) | 專案總覽、開源範圍、模組速覽、介面截圖、常見問題 |
| [功能與能力](https://alibabamayun888.github.io/fishing-master-cocos-game/features.html) | 開源程式碼切片與完整商業版 7 大系統能力逐項對照 |
| [架構與目錄](https://alibabamayun888.github.io/fishing-master-cocos-game/architecture.html) | C++ + Python 嵌入引擎、Lua 子遊戲熱更機制與目錄結構 |
| [部署與建置](https://alibabamayun888.github.io/fishing-master-cocos-game/deployment.html) | PyPy / Twisted / MySQL / Redis 環境與 Android NDK 建置步驟 |
| [常見問題](https://alibabamayun888.github.io/fishing-master-cocos-game/zh-tw/faq.html) | 開源範圍、授權條款、二次開發與商業授權說明 |

---

## 核心程式碼模組（倉庫真實檔案）

| 模組 | 程式碼位置 | 說明 |
| --- | --- | --- |
| 服務主入口 | `main.cpp` / `svc.cpp` / `svc.h` | 背景服務啟動、`SIGUSR1` 設定熱重載、`SIGTERM` 優雅退出與 zlib 壓縮校驗 |
| 網路與請求調度 | `sproxy.h` / `processor.h` | SProxy 代理核心、多執行緒任務佇列（`ThreadDataType`）與 `CmdMap` 指令路由 |
| C++ 嵌入 Python 引擎 | `pythonengine.cpp` / `pythonengine.h` / `pyinterface.h` / `pyutil.h` | 封裝 `Cpp2PythonContext`，將登入、登出、協議指令、計時器與熱更事件分發給 Python 腳本 |
| 維運管理指令 | `admin_commands.cpp` / `admin_commands.h` / `config.h` | 線上 `reload_conf` 設定重載、`stats` 執行狀態統計與腳本路徑巨集定義 |
| 客戶端子遊戲入口 | `GameEntry.lua` / `_init.lua` | 子遊戲插件註冊、砲台/金幣門檻校驗（`checkLimit`）與 CDN 熱更壓縮包下載（`download`） |
| 視圖與演算法模組 | `view/` / `utils/Solution.lua` | 大廳背景、選單互動、賠率與收益顯示、規則與設定面板及連線結算邏輯 |

---

## 7 大玩法系統（完整商業版）

| 系統 | 說明 |
| --- | --- |
| **捕魚** | 深海巨獸、幽靈船長、海妖漩渦等多倍率魚場（1–10000 倍），支援鎖定、狂暴（X2/X4）、冰凍、核彈、號角與神燈技能，含獎金魚獎池 |
| **鍛造** | 裝備鍛造、強化、進階，提供屬性與打魚收益加成 |
| **砲台** | 多套炫酷砲台皮膚與陣法光環，獨立升級路線 |
| **背包** | 彈頭、鑽石、魔晶、裝備、材料統一管理與使用 |
| **兌換** | 魔晶 / 積分 / 勳章兌換金幣、彈頭或實體話費獎勵 |
| **公會** | 建立 / 加入公會、公會排行榜、公會任務與公會紅包 |
| **寵物** | 犬小八、孫大聖、貔貅龍等寵物培養、隨行出戰、每日單炸 / 七日累炸寵物亂鬥與排行積分獎勵 |

---

## 📱 產品截圖預覽

<table>
  <tr>
    <td><img src="docs/assets/screenshots/3333.png" alt="捕魚掌門人主大廳介面" width="380"><br/><sub>遊戲主大廳（魔力場 / 經典模式 / 7 大系統入口）</sub></td>
    <td><img src="docs/assets/screenshots/5555.png" alt="捕魚掌門人漁場選擇介面" width="380"><br/><sub>多倍率漁場選擇（1-10000 倍 · 支援選座）</sub></td>
  </tr>
  <tr>
    <td><img src="docs/assets/screenshots/9999.png" alt="捕魚實戰介面" width="380"><br/><sub>捕魚實戰（鎖定 / 狂暴 / 彈頭 / 冰凍 / 寵物隨行）</sub></td>
    <td><img src="docs/assets/screenshots/88888.png" alt="捕魚擊殺爆金特效" width="380"><br/><sub>高倍 BOSS 擊殺與砲台光環特效</sub></td>
  </tr>
  <tr>
    <td><img src="docs/assets/screenshots/0000000.png" alt="捕魚大獎爆金結算" width="380"><br/><sub>爆金大獎特效（獎金魚獎池 & 新手任務）</sub></td>
    <td><img src="docs/assets/screenshots/4444.png" alt="海魔來襲活動與魔晶兌換" width="380"><br/><sub>海魔來襲（魔晶兌換核彈金幣 & 排行）</sub></td>
  </tr>
  <tr>
    <td><img src="docs/assets/screenshots/6666.png" alt="寵物亂鬥介面" width="380"><br/><sub>寵物亂鬥（每日單炸 / 七日累炸 & 排行獎勵）</sub></td>
    <td><img src="docs/assets/screenshots/2222.png" alt="每日簽到獎勵介面" width="380"><br/><sub>每日簽到（連續 7 天 & 累計簽到開話費彈頭）</sub></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><img src="docs/assets/screenshots/77777.png" alt="特色玩法房間合集" width="460"><br/><sub>特色玩法合集（彈頭奪寶 / 玉石房間 / 水滸傳 / 百人拼十）</sub></td>
  </tr>
</table>

---

## 聯絡方式與商業合作

完整未加密源碼、資料庫與營運後台、預建置試玩 APK、商業部署授權及客製開發，請透過以下方式聯絡：

- Telegram：[@alibabama401](https://t.me/alibabama401)
- Email：<ttpoker40@gmail.com>
- GitHub：[@alibabamayun888](https://github.com/alibabamayun888)

---

## 授權與合規

本倉庫開源部分程式碼以 [MIT License](LICENSE) 發布，可自由用於學習、研究與二次開發；完整商業工程請見 [COMMERCIAL-LICENSE.md](COMMERCIAL-LICENSE.md)。商業部署前請自行確認所在地區關於線上遊戲法規、虛擬貨幣兌換、支付結算與未成年人保護之合規要求。
