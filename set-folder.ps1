
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$ConfigFile = Join-Path $Root "保存目录.txt"
Add-Type -AssemblyName System.Windows.Forms
$dlg = New-Object System.Windows.Forms.FolderBrowserDialog
$dlg.Description = "选一个文件夹，以后下载的视频都固定存到这里"
$dlg.ShowNewFolderButton = $true
if (Test-Path $ConfigFile) {
    $cur = (Get-Content $ConfigFile -Encoding UTF8 | Select-Object -First 1)
    if ($cur -and (Test-Path $cur.Trim())) { $dlg.SelectedPath = $cur.Trim() }
}
if ($dlg.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
    Set-Content -Path $ConfigFile -Value $dlg.SelectedPath -Encoding UTF8
    Write-Host "设好了，以后都下载到：" -ForegroundColor Green
    Write-Host $dlg.SelectedPath
    Write-Host "想再换，重新双击 0 号就行。"
} else {
    Write-Host "没选，保持原来的设置。"
}
