# Prepare upstream candidates without overwriting the active library.
[CmdletBinding()]
param([string[]]$Skill, [switch]$Download)
$ErrorActionPreference = 'Stop'
$updatesRoot = $PSScriptRoot
$libraryRoot = Split-Path -Parent $updatesRoot
if (-not (Test-Path -LiteralPath (Join-Path $libraryRoot '_skills') -PathType Container)) {
    throw 'Frontcraft library not found. Keep updates/ inside the complete library.'
}
$inventory = Get-Content -LiteralPath (Join-Path $updatesRoot 'skills-lock.json') -Raw | ConvertFrom-Json
$entries = @($inventory.skills.PSObject.Properties)
if ($Skill) {
    foreach ($requested in $Skill) {
        if ($requested -notin $entries.Name) { throw "Unknown skill: $requested" }
    }
    $entries = @($entries | Where-Object { $_.Name -in $Skill })
}
if ($Download) {
    Get-Command git -ErrorAction Stop | Out-Null
    $runRoot = Join-Path $updatesRoot ('_downloads/' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $runRoot | Out-Null
}
$failures = 0
foreach ($entry in $entries) {
    $name = $entry.Name
    $info = $entry.Value
    if ($info.updatePolicy -eq 'manual-local-adaptation') {
        Write-Output "$name : local adaptation from $($info.source); review upstream manually; preserved"
        continue
    }
    if ($info.sourceType -eq 'manual') {
        Write-Output "$name : local skill; preserved"
        continue
    }
    if ($info.source -notmatch '^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$' -or $name -notmatch '^[a-z0-9-]+$') {
        throw "Invalid source/name for $name"
    }
    if (-not $Download) {
        Write-Output "$name : candidate from $($info.source); active files and local overrides preserved"
        continue
    }
    try {
        $cloneDir = Join-Path $runRoot $name
        & git -c core.hooksPath=NUL clone --depth 1 --no-recurse-submodules -- "https://github.com/$($info.source).git" $cloneDir
        if ($LASTEXITCODE -ne 0) { throw "Clone failed" }
        $commit = & git -C $cloneDir rev-parse HEAD
        if ($LASTEXITCODE -ne 0) { throw "Cannot resolve upstream commit" }
        # Discover by frontmatter name: repository folder names may differ.
        $matches = @(Get-ChildItem -LiteralPath $cloneDir -Filter SKILL.md -Recurse -File |
            Where-Object { (Get-Content -LiteralPath $_.FullName -Raw) -match ("(?m)^name:\s*['""]?" + [regex]::Escape($name) + "['""]?\s*$") })
        if ($matches.Count -ne 1) { throw "Expected one matching SKILL.md; found $($matches.Count)" }
        $candidate = $matches[0].FullName
        $active = Join-Path $libraryRoot (Join-Path $info.folder "$name/SKILL.md")
        if (-not (Test-Path -LiteralPath $active)) {
            $active = Join-Path $libraryRoot (Join-Path $info.folder 'SKILL.md')
        }
        [ordered]@{
            skill = $name
            source = $info.source
            upstreamCommit = "$commit".Trim()
            candidate = $candidate
            candidateSha256 = (Get-FileHash -LiteralPath $candidate -Algorithm SHA256).Hash
            active = $active
            localNote = $info.note
            status = 'pending-review'
        } | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $runRoot "$name.review.json") -Encoding UTF8
        Write-Output "$name : candidate saved; review the complete skill directory against active files"
    } catch {
        $failures++
        Write-Warning "$name : $($_.Exception.Message)"
    }
}
if ($Download) { Write-Output "Candidates: $runRoot. No active skill or lock entry was changed. Merge reviewed changes and run agent evals before adoption." }
else { Write-Output 'Preview only. Use -Download to fetch candidates for review; -Skill accepts selected skill names.' }
if ($failures) { exit 1 }
