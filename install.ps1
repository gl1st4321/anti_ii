param([string]$UserRoot = $env:USERPROFILE)
$ErrorActionPreference = 'Stop'
$map = [ordered]@{
  'zero-slop' = 'zero-slop/skills/zero-slop'
  'human-writing' = 'human-writing'
  'humanizer' = 'humanizer'
  'design-taste-frontend' = 'taste/skills/taste-skill'
  'ui-ux-pro-max' = 'ui-ux/.claude/skills/ui-ux-pro-max'
  'design-motion-principles' = 'motion/skills/design-motion-principles'
}
foreach ($key in $map.Keys) {
  $src = Join-Path "$PSScriptRoot/upstream" $map[$key]
  if (!(Test-Path "$src/SKILL.md")) { throw "Missing $key. Run git submodule update --init --recursive." }
}
foreach ($dir in @("$UserRoot/.agents/skills", "$UserRoot/.gemini/config/skills")) {
  [IO.Directory]::CreateDirectory($dir) | Out-Null
  foreach ($key in $map.Keys) {
    $src = Join-Path "$PSScriptRoot/upstream" $map[$key]
    $dest = Join-Path $dir $key
    if (Test-Path $dest) {
      if (!(Test-Path "$dest/SKILL.md") -or ([IO.File]::ReadAllText("$dest/SKILL.md").Replace([string][char]13, [string]::Empty)) -cne ([IO.File]::ReadAllText("$src/SKILL.md").Replace([string][char]13, [string]::Empty))) {
        Write-Warning "Existing installation preserved at $dest"
      }
      continue
    }
    if ($key -eq 'human-writing') {
      [IO.Directory]::CreateDirectory($dest) | Out-Null
      foreach ($item in @('SKILL.md','GLOBAL_RULES.md','assets','tools','LICENSE','SOURCES.md','THIRD_PARTY_LICENSES.md')) {
        Copy-Item -LiteralPath (Join-Path $src $item) -Destination $dest -Recurse
      }
    } else {
      New-Item -ItemType Junction -Path $dest -Target $src | Out-Null
    }
  }
}
$line = "Apply the user's writing and interface rules in $PSScriptRoot\RULES.md. For UI reviews consult $PSScriptRoot\tiktok-7714362597159488776.md when relevant."
foreach ($file in @("$UserRoot/.codex/AGENTS.md", "$UserRoot/.gemini/GEMINI.md")) {
  [IO.Directory]::CreateDirectory((Split-Path $file)) | Out-Null
  if (!(Test-Path $file) -or !([IO.File]::ReadAllText($file).Contains($line))) {
    [IO.File]::AppendAllText($file, [Environment]::NewLine + $line + [Environment]::NewLine)
  }
}
Write-Output 'anti_ii installed for Codex and Antigravity.'

