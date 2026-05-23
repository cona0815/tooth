$ErrorActionPreference = "Stop"

$srcRoot = Split-Path -Parent $PSScriptRoot
$gameName = -join ([char[]](0x5237,0x7259,0x5927,0x4F5C,0x6230,0x5F,0x50CF,0x7D20,0x5854,0x9632,0x904A,0x6232,0x2E,0x68,0x74,0x6D,0x6C))
$game = Join-Path $srcRoot $gameName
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

if (!(Test-Path -LiteralPath $game)) { throw "Game HTML not found: $game" }
if (!(Test-Path -LiteralPath $assetsDst)) { New-Item -ItemType Directory -Path $assetsDst | Out-Null }
Copy-Item -LiteralPath $game -Destination (Join-Path $PSScriptRoot "index.html") -Force
foreach ($asset in $assetList) {
  $src = Join-Path $assetsSrc $asset
  if (!(Test-Path -LiteralPath $src)) { throw "Missing asset: $src" }
  Copy-Item -LiteralPath $src -Destination (Join-Path $assetsDst $asset) -Force
}
Write-Host "Deploy package updated."