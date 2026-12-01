$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$skill = Join-Path $root '.claude/skills/evidence-review/SKILL.md'
$readme = Get-Content -Raw -LiteralPath (Join-Path $root 'README.md')
$example = Get-Content -Raw -LiteralPath (Join-Path $root 'examples/invoice-rounding.md')
$text = Get-Content -Raw -LiteralPath $skill
$yaml = [regex]::Match($text, '^---\r?\n([\s\S]*?)\r?\n---\r?\n')
if (-not $yaml.Success) { throw 'Missing top-level skill frontmatter' }
$block = $yaml.Groups[1].Value
if ($block -notmatch '(?m)^name: evidence-review\r?$' -or
    $block -notmatch '(?m)^description: .+' -or
    $block -notmatch '(?m)^disable-model-invocation: true\r?$') { throw 'Invalid name, description, or invocation mode' }
if ($block -match '(?m)^allowed-tools\s*:' -or $text -match '(?m)^\s*!`') { throw 'Unexpected tool grant or dynamic command injection' }
if (-not $readme.Contains('/evidence-review') -or -not $readme.Contains('examples/invoice-rounding.md')) { throw 'Usage or example is missing' }
if (-not $example.Contains('src/invoice.js:11') -or -not $example.Contains('No tests were run')) { throw 'Example must cite evidence and distinguish test execution' }
Write-Output 'Evidence Review structure: PASS'
