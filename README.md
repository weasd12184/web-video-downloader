<div align="center">

<img src="assets/banner.png" alt="网页视频满速下载器 Web Video Downloader" width="100%">

# 网页视频满速下载器

### Web Video Downloader

**双击 · 粘贴链接 · 满速下载** —— 不用敲命令，不用装 Python

**Double-click · Paste a link · Download at full speed** — no command line, no Python required

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Platform: Windows](https://img.shields.io/badge/Platform-Windows-blue.svg)](#使用--usage)
[![Powered by yt-dlp](https://img.shields.io/badge/Powered%20by-yt--dlp-red.svg)](https://github.com/yt-dlp/yt-dlp)
[![aria2 16 threads](https://img.shields.io/badge/aria2-16%20threads-green.svg)](https://github.com/aria2/aria2)
[![FFmpeg](https://img.shields.io/badge/FFmpeg-merge-purple.svg)](https://ffmpeg.org/)

</div>

> 本项目是基于开源工具 [yt-dlp](https://github.com/yt-dlp/yt-dlp)、[aria2](https://github.com/aria2/aria2) 与 [FFmpeg](https://ffmpeg.org/) 的二次开发封装脚本，与上述项目作者无隶属或背书关系。版权与第三方声明见 [NOTICE.md](NOTICE.md)。
>
> This is an independent wrapper around the open-source tools yt-dlp, aria2 and FFmpeg. It is not affiliated with or endorsed by their authors. See [NOTICE.md](NOTICE.md).

---

## ✨ 功能 / Features

| 编号 | 功能 | 说明 |
| :---: | --- | --- |
| 0 | 📁 固定保存目录 | 选一次文件夹，以后所有下载都存那里 |
| 1 | 🎬 单个视频下载 | 粘贴链接，最高画质、16 线程 |
| 2 | 📚 播放列表/合集 | 可选第几到第几条，已下过的自动跳过 |
| 3 | 🎵 只下音频 | 自动转 MP3 |
| 4 | 🔄 一键更新 | 更新 yt-dlp 到最新版 |
| 5 | 🌐 整页批量下载 | 粘贴列表页/作者主页，扫出页面上所有视频逐个下载，可连下多页 |
| 6 | 🌙 下完自动关机 | 监控下载进程，全部下完后自动关机 |

| No. | Feature | Description |
| :---: | --- | --- |
| 0 | 📁 Fixed save folder | Choose once; everything is saved there |
| 1 | 🎬 Single video | Paste a link; best quality, 16 threads |
| 2 | 📚 Playlist / collection | Optional item range; already-downloaded items are skipped |
| 3 | 🎵 Audio only | Converted to MP3 automatically |
| 4 | 🔄 One-click update | Updates yt-dlp to the latest version |
| 5 | 🌐 Whole-page batch | Paste a listing/author page; scans and downloads every video on it, across multiple pages |
| 6 | 🌙 Auto-shutdown | Watches the download and shuts the PC down when done |

> 工具本身不限速；实际速度取决于你的宽带、对方服务器与代理节点。
>
> The tool itself imposes no speed limit; actual speed depends on your bandwidth, the server, and your proxy node.

---

## 🚀 使用 / Usage

```text
1. 下载本仓库 ZIP 并解压
2. 双击 0 号设置保存目录（可选）
3. 双击 1 号，首次运行自动下载 yt-dlp + aria2 + FFmpeg（约 150MB，只下一次）
4. 粘贴视频链接，按回车
```

```text
1. Download this repository as ZIP and extract it
2. Double-click No. 0 to set the save folder (optional)
3. Double-click No. 1; first run fetches yt-dlp + aria2 + FFmpeg (~150 MB, one time)
4. Paste a video link and press Enter
```

下载慢也可以自己手动下载三件套放进 `tools` 文件夹：`yt-dlp.exe`、`aria2c.exe`、`ffmpeg.exe`、`ffprobe.exe`，官方链接见 [NOTICE.md](NOTICE.md)。

If that download is slow, fetch the tools manually into the `tools` folder: `yt-dlp.exe`, `aria2c.exe`, `ffmpeg.exe`, `ffprobe.exe`. Official links are in [NOTICE.md](NOTICE.md).

国外网站需要先开代理/VPN 全局模式；国内网站直连即可。

Sites blocked in your region need a proxy/VPN in global (TUN) mode first; domestic sites work directly.

---

---

## 🌐 支持平台 / Supported Platforms

底层 yt-dlp 支持 **1,700+ 个站点**，常用的都在：

| 分类 | 平台 |
| --- | --- |
| 🇨🇳 国内 | B站（视频/番剧/收藏夹/UP主主页）、抖音、西瓜视频、爱奇艺、优酷、微博、小红书、知乎、今日头条、AcFun、斗鱼、虎牙、梨视频、搜狐视频、网易云音乐 |
| 🌍 国外 | YouTube、TikTok、X/Twitter、Instagram、Facebook、Reddit、Pinterest、Vimeo、Dailymotion、Twitch、SoundCloud、TED、BBC、CNN、Niconico |
| ➕ 更多 | 完整清单见 yt-dlp 官方 [supported sites](https://github.com/yt-dlp/yt-dlp/blob/master/supportedsites.md)；不在清单里的网站也可能通过通用提取器 + 5 号整页批量模式下载 |

Powered by yt-dlp with support for **1,700+ sites**, including:

| Category | Platforms |
| --- | --- |
| 🇨🇳 China | Bilibili, Douyin, Xigua, iQiyi, Youku, Weibo, Xiaohongshu, Zhihu, Toutiao, AcFun, Douyu, Huya, Pear Video, Sohu, NetEase Cloud Music |
| 🌍 Global | YouTube, TikTok, X/Twitter, Instagram, Facebook, Reddit, Pinterest, Vimeo, Dailymotion, Twitch, SoundCloud, TED, BBC, CNN, Niconico |
| ➕ More | Full list: yt-dlp [supported sites](https://github.com/yt-dlp/yt-dlp/blob/master/supportedsites.md). Unlisted sites may still work via the generic extractor plus No. 5 whole-page mode |

> 站点改版可能让个别平台暂时失效，运行 4 号更新 yt-dlp 通常可修复。需要登录/VIP 的内容需账号本身有权限，本工具不绕过付费墙与 DRM。
>
> Site changes can temporarily break individual platforms; run No. 4 to update yt-dlp. Login/VIP content requires an account that already has access — this tool does not bypass paywalls or DRM.

## ⚙️ 工作原理 / How it works

```mermaid
flowchart LR
    A["粘贴链接<br>Paste a link"] --> B["yt-dlp 解析视频流<br>Extract stream"]
    B --> C["aria2 16 线程下载<br>16-thread download"]
    C --> D["FFmpeg 合并音视频<br>Merge audio + video"]
    D --> E["保存到指定文件夹<br>Saved to your folder"]
```

---

## ❓ 常见问题 / FAQ

<details>
<summary><b>下载速度慢怎么办？/ Why is it slow?</b></summary>

工具本身不限速。速度上限 = 宽带、对方服务器、代理节点三者中最低的那个。国外网站走代理时，换离得近的节点（香港/日本/新加坡）通常最快。

The tool has no speed cap. Your ceiling is the lowest of your bandwidth, the server, and your proxy node. For foreign sites, a nearby proxy node is usually fastest.

</details>

<details>
<summary><b>需要开 VPN 吗？/ Do I need a VPN?</b></summary>

国内网站直连即可；国外网站需要代理/VPN 全局模式，只开浏览器插件不够。

Domestic sites work directly. Blocked foreign sites need a proxy/VPN in global (TUN) mode; a browser-only extension is not enough.

</details>

<details>
<summary><b>列表页链接能直接下吗？/ Can it download a listing page?</b></summary>

用 5 号。它会扫出页面上所有视频链接逐个下载，还可以连下多页，已下过的自动跳过。

Use No. 5. It scans the page for every video link, downloads them one by one across multiple pages, and skips ones you already have.

</details>

---

## 📄 说明 / Notes

- 本仓库只包含作者编写的脚本（MIT 许可证，见 [LICENSE](LICENSE)），不包含、不重新分发任何第三方二进制文件
- 第三方工具的版权归其作者所有，许可证见 [NOTICE.md](NOTICE.md)
- 请只下载你有权保存的内容，并遵守目标网站的服务条款与当地法律法规；因使用本工具产生的后果由使用者自行承担

- This repository contains only the author's own scripts (MIT License, see [LICENSE](LICENSE)); it does not include or redistribute any third-party binaries
- Copyright of the third-party tools belongs to their respective authors; see [NOTICE.md](NOTICE.md) for their licenses
- Only download content you have the right to save, and follow the target site's terms of service and your local laws; you are responsible for how you use this tool

---

## ⚖️ 许可证 / License

本仓库脚本：MIT © 2026 weasd12184。第三方工具保留其各自许可证，见 [NOTICE.md](NOTICE.md)。

Scripts in this repository: MIT © 2026 weasd12184. Third-party tools retain their own licenses — see [NOTICE.md](NOTICE.md).

<div align="center">

**如果这个工具帮到了你，欢迎点个 ⭐ Star**

**If this tool helped you, a ⭐ Star is appreciated**

</div>
