[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
Write-Host "=== 下完自动关机 ===" -ForegroundColor Green
Write-Host "正在盯着 yt-dlp 下载进程。连续 3 分钟没有下载进程，就自动关机（关机前有 60 秒可以取消）。"
Write-Host "不想关机了就直接关掉这个窗口；已经弹出关机倒计时的话，在运行里输入 shutdown /a 取消。"
Write-Host ""
$idle = 0
$seen = $false
while ($true) {
    $proc = Get-Process -Name "yt-dlp" -ErrorAction SilentlyContinue
    if ($proc) {
        $seen = $true
        $idle = 0
        Write-Host "$(Get-Date -Format 'HH:mm:ss') 正在下载中，继续等..."
    } else {
        if (-not $seen) {
            Write-Host "$(Get-Date -Format 'HH:mm:ss') 还没检测到下载进程，等下载开始..."
        } else {
            $idle++
            Write-Host "$(Get-Date -Format 'HH:mm:ss') 没检测到下载进程（$idle/6），确认是不是下完了..."
            if ($idle -ge 6) { break }
        }
    }
    Start-Sleep -Seconds 30
}
Write-Host "下载已结束，60 秒后关机。取消请运行 shutdown /a" -ForegroundColor Yellow
shutdown.exe /s /t 60 /c "视频下载完成，自动关机。取消请运行 shutdown /a"
