param([string]$Mode = "video")
$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$Tools = Join-Path $Root "tools"
$ConfigFile = Join-Path $Root "保存目录.txt"
$Out = Join-Path $Root "下载好的视频"
if (Test-Path $ConfigFile) {
    $saved = (Get-Content $ConfigFile -Encoding UTF8 | Select-Object -First 1)
    if ($saved) { $saved = $saved.Trim().Trim('"') }
    if ($saved -and (Test-Path (Split-Path $saved -Qualifier))) { $Out = $saved }
    elseif ($saved) { Write-Host "保存目录 $saved 所在的盘不存在，先用默认文件夹。重新运行 0 号设置即可。" -ForegroundColor Yellow }
}
New-Item -ItemType Directory -Force -Path $Tools, $Out | Out-Null
$Yt = Join-Path $Tools "yt-dlp.exe"
$Aria = Join-Path $Tools "aria2c.exe"
$Ffmpeg = Join-Path $Tools "ffmpeg.exe"

function Get-File($Url, $Dest) {
    Write-Host "正在下载 $Url" -ForegroundColor Cyan
    $curl = Join-Path $env:SystemRoot "System32\curl.exe"
    if (Test-Path $curl) {
        & $curl -L --fail --progress-bar -o $Dest $Url
        if ($LASTEXITCODE -ne 0) { throw "下载失败：$Url" }
    } else {
        $ProgressPreference = "SilentlyContinue"
        Invoke-WebRequest -Uri $Url -OutFile $Dest -UseBasicParsing
    }
}

if (-not (Test-Path $Yt)) {
    Get-File "https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp.exe" $Yt
}
if (-not (Test-Path $Aria)) {
    $zip = Join-Path $Tools "aria2.zip"
    Get-File "https://github.com/aria2/aria2/releases/download/release-1.37.0/aria2-1.37.0-win-64bit-build1.zip" $zip
    Expand-Archive $zip -DestinationPath $Tools -Force
    Get-ChildItem $Tools -Recurse -Filter "aria2c.exe" | Select-Object -First 1 | ForEach-Object { Copy-Item $_.FullName $Aria -Force }
    Remove-Item $zip -Force
}
if (-not (Test-Path $Ffmpeg)) {
    $sys = Get-Command ffmpeg -ErrorAction SilentlyContinue
    if ($sys) { Copy-Item $sys.Source $Ffmpeg -Force }
    else {
        Write-Host "首次运行需下载 ffmpeg（合并高清视频和音频用，约 119MB，只下一次）..." -ForegroundColor Yellow
        $zip = Join-Path $Tools "ffmpeg.zip"
        Get-File "https://www.gyan.dev/ffmpeg/builds/ffmpeg-release-essentials.zip" $zip
        Expand-Archive $zip -DestinationPath $Tools -Force
        Get-ChildItem $Tools -Recurse -Filter "ffmpeg.exe" | Select-Object -First 1 | ForEach-Object { Copy-Item $_.FullName $Ffmpeg -Force }
        Get-ChildItem $Tools -Recurse -Filter "ffprobe.exe" | Select-Object -First 1 | ForEach-Object { Copy-Item $_.FullName (Join-Path $Tools "ffprobe.exe") -Force }
        Remove-Item $zip -Force
    }
}

if ($Mode -eq "page") {
    Write-Host "=== 下载当前页面全部视频 ===" -ForegroundColor Green
    Write-Host "保存目录：$Out"
    Write-Host "粘贴列表页链接（分类页/作者主页的第几页），扫出页面上所有视频逐个下载。"
    Write-Host "已下过的自动跳过；直接按回车退出。国外站先开 VPN 全局模式。"
    Write-Host ""
    while ($true) {
        $pageUrl = Read-Host "列表页链接"
        if ([string]::IsNullOrWhiteSpace($pageUrl)) { break }
        $pageUrl = $pageUrl.Trim().Trim('"')
        $pagesInput = Read-Host "下几页？直接回车 = 只下当前页；填 3 = 连下 3 页"
        $pageCount = 1
        if ($pagesInput -match '^\s*(\d+)\s*$') { $pageCount = [Math]::Max(1, [int]$Matches[1]) }
        $links = @()
        for ($p = 0; $p -lt $pageCount; $p++) {
            $curUrl = $pageUrl
            if ($p -gt 0) {
                $u = [Uri]$pageUrl
                if ($u.AbsolutePath -match '^(.*/)(\d+)/?$') {
                    $nextPath = $Matches[1] + ([int]$Matches[2] + $p) + "/"
                } else {
                    $nextPath = $u.AbsolutePath.TrimEnd('/') + "/" + ($p + 1) + "/"
                }
                $curUrl = $u.Scheme + "://" + $u.Host + $nextPath
            }
            $ProgressPreference = "SilentlyContinue"
            try {
                $resp = Invoke-WebRequest -Uri $curUrl -UseBasicParsing -TimeoutSec 30
                $html = [System.Text.Encoding]::UTF8.GetString($resp.RawContentStream.ToArray())
            } catch {
                Write-Host "打不开 $curUrl ：$($_.Exception.Message)" -ForegroundColor Red
                Write-Host "浏览器里需要开 VPN 才能打开的站，下载时也要开全局模式。"
                break
            }
            $base = [Uri]$curUrl
            $found = 0
            foreach ($m in [regex]::Matches($html, 'href="([^"]+)"')) {
                $href = $m.Groups[1].Value
                if ($href -match '/v/[A-Za-z0-9_-]+/?$') {
                    $abs = (New-Object Uri($base, $href)).AbsoluteUri
                    if ($links -notcontains $abs) { $links += $abs; $found++ }
                }
            }
            Write-Host "第 $($p + 1) 页扫到 $found 个新视频：$curUrl"
            if ($found -eq 0) { break }
        }
        if ($links.Count -eq 0) {
            Write-Host "没扫到视频链接（只认 /v/ 这种视频页链接）。" -ForegroundColor Yellow
            continue
        }
        Write-Host "共扫到 $($links.Count) 个视频。" -ForegroundColor Cyan
        $limit = Read-Host "下几个？直接回车 = 全部；填数字 = 只下前几个"
        if ($limit -match '^\s*(\d+)\s*$') { $links = @($links | Select-Object -First ([int]$Matches[1])) }
        $i = 0
        foreach ($link in $links) {
            $i++
            Write-Host ""
            Write-Host "[$i/$($links.Count)] $link" -ForegroundColor Cyan
            $name = $null
            try {
                $vresp = Invoke-WebRequest -Uri $link -UseBasicParsing -TimeoutSec 30
                $vhtml = [System.Text.Encoding]::UTF8.GetString($vresp.RawContentStream.ToArray())
                if ($vhtml -match '<title>([^<]+)</title>') {
                    $name = [System.Net.WebUtility]::HtmlDecode($Matches[1])
                    $name = $name -replace '\s*-\s*[^-]*在线观看\s*$', ''
                    $name = $name -replace '[\\/:*?"<>|]', '_'
                    if ($name.Length -gt 120) { $name = $name.Substring(0, 120) }
                }
            } catch {}
            $ytArgs = @("-N", "16", "--ffmpeg-location", $Tools, "-P", $Out, "--no-mtime", "--no-playlist",
                        "--download-archive", (Join-Path $Out "已下载记录.txt"))
            if ($name) { $ytArgs += @("-o", (($name -replace '%', '%%') + ".%(ext)s")) }
            else { $ytArgs += @("-o", "%(title).150s [%(id)s].%(ext)s") }
            if (Test-Path $Aria) { $ytArgs += @("--external-downloader", $Aria, "--external-downloader-args", "aria2c:-x 16 -s 16 -k 1M --summary-interval=1") }
            & $Yt @ytArgs $link
            if ($LASTEXITCODE -ne 0) { Write-Host "这一条失败，跳过继续下一条。" -ForegroundColor Yellow }
        }
        Write-Host ""
        Write-Host "处理完了，文件在 $Out" -ForegroundColor Green
        Write-Host ""
    }
    exit
}

Write-Host "=== yt-dlp 满速下载器 ===" -ForegroundColor Green
Write-Host "保存目录：$Out（想换就先关掉，运行 0 号设置）"
Write-Host "把视频链接粘贴进来按回车，下载完可以继续粘贴下一个；直接按回车退出。"
Write-Host "国外网站先开 VPN 全局模式再下；连接超时基本就是 VPN 没开或节点断了。"
Write-Host ""

while ($true) {
    $url = Read-Host "视频链接"
    if ([string]::IsNullOrWhiteSpace($url)) { break }
    $url = $url.Trim().Trim('"')
    $ytArgs = @("-N", "16", "--ffmpeg-location", $Tools, "-P", $Out,
                "-o", "%(title).150s [%(id)s].%(ext)s", "--no-mtime")
    if (Test-Path $Aria) {
        $ytArgs += @("--external-downloader", $Aria, "--external-downloader-args", "aria2c:-x 16 -s 16 -k 1M --summary-interval=1")
    }
    if ($Mode -eq "audio") {
        $ytArgs += @("-x", "--audio-format", "mp3", "--audio-quality", "0", "--no-playlist")
    } elseif ($Mode -eq "playlist") {
        $ytArgs += @("-f", "bv*+ba/b", "--merge-output-format", "mp4/mkv", "--yes-playlist",
                     "--download-archive", (Join-Path $Out "已下载记录.txt"))
        $range = Read-Host "下第几到第几条？例如 1-20（直接按回车 = 全部）"
        if ($range -match '^\s*(\d+)\s*-\s*(\d+)\s*$') { $ytArgs += @("--playlist-items", "$($Matches[1]):$($Matches[2])") }
        elseif ($range -match '^\s*(\d+)\s*$') { $ytArgs += @("--playlist-items", "1:$($Matches[1])") }
    } else {
        $ytArgs += @("-f", "bv*+ba/b", "--merge-output-format", "mp4/mkv", "--no-playlist")
    }
    Write-Host "开始下载（最高画质，16 线程）..." -ForegroundColor Cyan
    & $Yt @ytArgs $url
    if ($LASTEXITCODE -eq 0) {
        Write-Host "完成，文件在 $Out 里。" -ForegroundColor Green
    } else {
        Write-Host "失败了。先确认 VPN 开着、链接在浏览器里能打开，再重试；还不行把红字截图发给 baby。" -ForegroundColor Red
    }
    Write-Host ""
}
