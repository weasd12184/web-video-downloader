# 网页视频满速下载器 / Web Video Downloader

Windows 免安装的网页视频下载工具：双击、粘贴链接、下载。不用敲命令，不用装 Python。

A portable Windows web-video downloader: double-click, paste a link, download. No command line, no Python required.

> 本项目是基于开源工具 [yt-dlp](https://github.com/yt-dlp/yt-dlp)、[aria2](https://github.com/aria2/aria2) 与 [FFmpeg](https://ffmpeg.org/) 的二次开发封装脚本，与上述项目作者无隶属或背书关系。版权与第三方声明见 [NOTICE.md](NOTICE.md)。
>
> This is an independent wrapper around the open-source tools yt-dlp, aria2 and FFmpeg. It is not affiliated with or endorsed by their authors. See [NOTICE.md](NOTICE.md).

## 功能 / Features

- **0 号**：设置固定保存目录（选一次，以后都存那里）
- **1 号**：粘贴单个视频链接，最高画质、16 线程下载
- **2 号**：下载整个播放列表/合集，可选第几到第几条，已下过的自动跳过
- **3 号**：只下载音频，转 MP3
- **4 号**：一键更新 yt-dlp
- **5 号**：下载当前页面全部视频——粘贴列表页/作者主页链接，扫出页面上所有视频逐个下载，可连下多页
- **6 号**：下完自动关机——监控下载进程，全部下完后自动关机
- 工具本身不限速；实际速度取决于你的宽带、对方服务器与代理节点

- **No. 0**: Set a fixed save folder (choose once, everything goes there)
- **No. 1**: Paste a single video link; best quality, 16-thread download
- **No. 2**: Download a whole playlist/collection, with an optional item range; already-downloaded items are skipped
- **No. 3**: Audio only, converted to MP3
- **No. 4**: One-click yt-dlp update
- **No. 5**: Download every video on the current page — paste a listing/author page link and it scans the page for all videos and downloads them one by one, across multiple pages if you want
- **No. 6**: Auto-shutdown when done — watches the download process and shuts the PC down after everything finishes
- The tool itself imposes no speed limit; actual speed depends on your bandwidth, the server, and your proxy node

## 使用 / Usage

1. 下载本仓库（Code → Download ZIP），解压到任意文件夹
2. 先双击 `0-设置下载保存目录.bat` 选好保存位置（可选，不选则存在包内「下载好的视频」）
3. 双击 `1-粘贴链接下载视频.bat`，首次运行自动从官方地址下载 yt-dlp、aria2、FFmpeg（约 150MB，只下一次）
4. 粘贴视频链接按回车即可

下载慢也可以自己手动下载三件套放进 `tools` 文件夹：`yt-dlp.exe`、`aria2c.exe`、`ffmpeg.exe`、`ffprobe.exe`，官方链接见 [NOTICE.md](NOTICE.md)。

国外网站需要先开代理/VPN 全局模式；国内网站直连即可。

1. Download this repository (Code → Download ZIP) and extract it anywhere
2. Double-click `0-设置下载保存目录.bat` to choose where files are saved (optional; defaults to the bundled "下载好的视频" folder)
3. Double-click `1-粘贴链接下载视频.bat`; on first run it downloads yt-dlp, aria2 and FFmpeg from their official sources (about 150 MB, one time only)
4. Paste a video link and press Enter

If that download is slow, you can also fetch the tools manually into the `tools` folder: `yt-dlp.exe`, `aria2c.exe`, `ffmpeg.exe`, `ffprobe.exe`. Official links are in [NOTICE.md](NOTICE.md).

Sites that are blocked in your region need a proxy/VPN in global (TUN) mode first; domestic sites work directly.

## 说明 / Notes

- 本仓库只包含作者编写的脚本（MIT 许可证，见 [LICENSE](LICENSE)），不包含、不重新分发任何第三方二进制文件
- 第三方工具的版权归其作者所有，许可证见 [NOTICE.md](NOTICE.md)
- 请只下载你有权保存的内容，并遵守目标网站的服务条款与当地法律法规；因使用本工具产生的后果由使用者自行承担

- This repository contains only the author's own scripts (MIT License, see [LICENSE](LICENSE)); it does not include or redistribute any third-party binaries
- Copyright of the third-party tools belongs to their respective authors; see [NOTICE.md](NOTICE.md) for their licenses
- Only download content you have the right to save, and follow the target site's terms of service and your local laws; you are responsible for how you use this tool

## 许可证 / License

本仓库脚本：MIT © 2026 weasd12184。第三方工具保留其各自许可证，见 [NOTICE.md](NOTICE.md)。

Scripts in this repository: MIT © 2026 weasd12184. Third-party tools retain their own licenses — see [NOTICE.md](NOTICE.md).
