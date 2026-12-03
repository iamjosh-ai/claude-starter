# Claude Code status line: model | context used | 5-hour and weekly plan usage | folder
# Claude Code pipes session JSON to stdin; whatever this prints becomes the status line.
$raw = [Console]::In.ReadToEnd()
try { $s = $raw | ConvertFrom-Json } catch { Write-Output "Claude"; exit 0 }

$parts = @()
if ($s.model.display_name) { $parts += $s.model.display_name }

$ctx = $s.context_window.used_percentage
if ($null -ne $ctx) { $parts += ("ctx {0:N0}%" -f [double]$ctx) }

$five = $s.rate_limits.five_hour.used_percentage
if ($null -ne $five) { $parts += ("5h {0:N0}%" -f [double]$five) }

$week = $s.rate_limits.seven_day.used_percentage
if ($null -ne $week) { $parts += ("7d {0:N0}%" -f [double]$week) }

$dir = $s.workspace.current_dir
if ($dir) { $parts += (Split-Path $dir -Leaf) }

Write-Output ($parts -join " | ")
