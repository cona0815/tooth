$ErrorActionPreference = "Stop"
$srcRoot = Split-Path -Parent $PSScriptRoot
$game = Join-Path $srcRoot "刷牙大作戰_像素塔防遊戲.html"
$assetsSrc = Join-Path $srcRoot "assets"
$assetsDst = Join-Path $PSScriptRoot "assets"
$assetList = @(
  "intro_oral_health_2026.mp4",
  "music_battle_1.mp3",
  "music_battle_2.mp3",
  "music_boss.mp3",
  "music_lose.mp3",
  "music_menu.mp3",
  "music_win.mp3",
  "tooth_enemies_action_sheet.png",
  "tooth_enemies_extra_sheet.png",
  "tooth_heroes_action_sheet.png",
  "tooth_kingdom_map.png",
  "toothpaste_wizard_sheet.png",
  "victory_thank_you_poster.png"
)

if (!(Test-Path -LiteralPath $game)) { throw "找不到遊戲主檔：$game" }
if (!(Test-Path -LiteralPath $assetsDst)) { New-Item -ItemType Directory -Path $assetsDst | Out-Null }
Copy-Item -LiteralPath $game -Destination (Join-Path $PSScriptRoot "index.html") -Force
foreach ($asset in $assetList) {
  $src = Join-Path $assetsSrc $asset
  if (!(Test-Path -LiteralPath $src)) { throw "找不到素材：$src" }
  Copy-Item -LiteralPath $src -Destination (Join-Path $assetsDst $asset) -Force
}
Write-Host "已同步部署版：$PSScriptRoot"