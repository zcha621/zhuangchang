param([string]$Message = 'Update Linjun Qi bilingual physician website')
$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$source = Join-Path $repoRoot 'qilinjun'
$publish = Join-Path $repoRoot 'local/qilinjun-publish'
$remote = 'https://github.com/zcha621/qilinjun.git'
function Invoke-Git {
    & git @args
    if ($LASTEXITCODE -ne 0) { throw "Git failed: $args" }
}
if (-not (Test-Path -LiteralPath (Join-Path $publish '.git'))) {
    Invoke-Git clone $remote $publish
}
$actualRemote = & git -C $publish remote get-url origin
if ($actualRemote -ne $remote) { throw 'Unexpected publishing remote; stopped.' }
if (& git -C $publish status --porcelain) { throw 'Publishing checkout has uncommitted changes; review them first.' }
Invoke-Git -C $publish fetch origin
$remoteHead = & git -C $publish ls-remote --heads origin main
if ($remoteHead) { Invoke-Git -C $publish pull --ff-only origin main }
# Explicit public assets only. Source CVs and certificate scans are never copied.
foreach ($name in @('index.html', 'en.html', 'LICENSE.txt', 'assets', 'images')) {
    Copy-Item -LiteralPath (Join-Path $source $name) -Destination $publish -Recurse -Force
}
[IO.File]::WriteAllText((Join-Path $publish 'CNAME'), "qilinjun.duckdns.org`n", (New-Object Text.UTF8Encoding($false)))
[IO.File]::WriteAllText((Join-Path $publish '.nojekyll'), '')
[IO.File]::WriteAllText((Join-Path $publish 'README.md'), "# Linjun Qi physician website`n`nChinese and English static website. Editable source: https://github.com/zcha621/zhuangchang/tree/master/qilinjun`n`nAdapted from Read Only by HTML5 UP, CC BY 3.0. See LICENSE.txt. Portrait and biographical content are supplied for this profile and are not stock template assets.`n", (New-Object Text.UTF8Encoding($false)))
Invoke-Git -C $publish add index.html en.html LICENSE.txt assets images CNAME .nojekyll README.md
& git -C $publish diff --cached --quiet
if ($LASTEXITCODE -eq 1) {
    Invoke-Git -C $publish commit -m $Message
    Invoke-Git -C $publish push origin HEAD:main
} elseif ($LASTEXITCODE -ne 0) { throw 'Could not inspect staged changes.' }
Write-Output 'Publishing repository synchronized. GitHub Pages serves main at the repository root.'
