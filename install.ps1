param([string]$Dest = "$env:USERPROFILE\.claude\skills")
$Src = Join-Path $PSScriptRoot 'skills'
New-Item -ItemType Directory -Force -Path $Dest | Out-Null
Get-ChildItem $Src -Directory | ForEach-Object { $target = Join-Path $Dest $_.Name; if (Test-Path $target) { Remove-Item $target -Recurse -Force }; Copy-Item $_.FullName $target -Recurse; Write-Host "installed $($_.Name)" }
Write-Host 'Done. Restart Claude Code, then ask: use ran-kpi-analysis to review this KPI file.'
