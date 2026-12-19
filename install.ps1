# Ajanları ve yönlendirme kurallarını ~\.claude altına kurar (Windows).
# Tekrar çalıştırmak güvenlidir: eski kurulumun üzerine yazar.
$ErrorActionPreference = 'Stop'

$RepoDir   = $PSScriptRoot
$ClaudeDir = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $HOME '.claude' }
$Start = '<!-- claude-agents:start -->'
$End   = '<!-- claude-agents:end -->'

$AgentsDir = Join-Path $ClaudeDir 'agents'
New-Item -ItemType Directory -Force -Path $AgentsDir | Out-Null
Copy-Item -Path (Join-Path $RepoDir 'agents\*.md') -Destination $AgentsDir -Force
Write-Host "Ajanlar kopyalandi: $AgentsDir"

$Target = Join-Path $ClaudeDir 'CLAUDE.md'
$lines = @()
if (Test-Path $Target) { $lines = @(Get-Content -Path $Target -Encoding UTF8) }
$kept = New-Object System.Collections.Generic.List[string]
$skip = $false
foreach ($l in $lines) {
    if ($l -eq $Start) { $skip = $true; continue }
    if ($l -eq $End)   { $skip = $false; continue }
    if (-not $skip) { $kept.Add($l) }
}
$text = ($kept -join "`n").TrimEnd()
$block = (Get-Content -Path (Join-Path $RepoDir 'global\CLAUDE.md') -Raw -Encoding UTF8).TrimEnd()
if ($text.Length -gt 0) { $text = $text + "`n`n" + $block + "`n" } else { $text = $block + "`n" }
[System.IO.File]::WriteAllText($Target, $text, (New-Object System.Text.UTF8Encoding($false)))
Write-Host "Yonlendirme kurallari eklendi: $Target"
Write-Host "Bitti. Acik Claude Code oturumlarini yeniden baslatin."
