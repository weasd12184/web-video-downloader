# 网页视频满速下载器 / Web Video Downloader

Windows 免安装的网页视频下载工具：双击、粘贴链接、下载。不用敲命令，不用装 Python。
A portable Windows web-video downloader: double-click, paste a link, download. No command line, no Python required.

> 本项目是基于开源工具 [yt-dlp](https://github.com/yt-dlp/yt-dlp)、[aria2](https://github.com/aria2/aria2) 与 [FFmpeg](https://ffmpeg.org/) 的二次开发封装脚本，与上述项目作者无隶属或背书关系。版权与第三方声明见 [NOTICE.md](NOTICE.md)。
>
> This is an independent wrapper around the open-source tools yt-dlp, aria2 and FFmpeg. It is not affiliated with or endorsed by their authors. See [NOTICE.md](NOTICE.md).

## 功能 / Features

- **1 号**：粘贴单个视频链接，最高画质、16 线程下载
- **2 号**：下载整个播放列表/合集，可选第几到第几条，已下过的自动跳过
- **3 号**：只下载音频，转 MP3
- **4 号**：一键更新 yt-dlp
- **5 号**：下载当前页面全部视频——粘贴列表页/作者主页链接，扫出页面上所有视频逐个下载，可连下多页
- **6 号**：下完自动关机——监控下载进程，全部下完后自动关机
- **0 号**：设置固定保存目录（选一次，以后都存那里）
- 工具本身不限速；实际速度取决于你的宽带、对方服务器与代理节点

## 使用 / Usage

1. 下载本仓库（Code → Download ZIP），解压到任意文件夹
2. 先双击 `0-设置下载保存目录.bat` 选好保存位置（可选，不选则存在包内「下载好的视频」）
3. 双击 `1-粘贴链接下载视频.bat`，首次运行自动从官方地址下载 yt-dlp、aria2、FFmpeg（约 150MB，只下一次）
4. 粘贴视频链接按回车即可

下载慢也可以自己手动下载三件套放进 `tools` 文件夹：`yt-dlp.exe`、`aria2c.exe`、`ffmpeg.exe`、`ffprobe.exe`，官方链接见 [NOTICE.md](NOTICE.md)。

国外网站需要先开代理/VPN 全局模式；国内网站直连即可。

## 说明 / Notes

- 本仓库只包含作者编写的脚本（MIT 许可证，见 [LICENSE](LICENSE)），不包含、不重新分发任何第三方二进制文件
- 第三方工具的版权归其作者所有，许可证见 [NOTICE.md](NOTICE.md)
- 请只下载你有权保存的内容，并遵守目标网站的服务条款与当地法律法规；因使用本工具产生的后果由使用者自行承担

## License

Scripts in this repository: MIT © 2026 weasd12184. Third-party tools retain their own licenses — see [NOTICE.md](NOTICE.md).
