$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
$manifest = Get-Content -Raw -LiteralPath (Join-Path $root 'plugin.json') | ConvertFrom-Json
$compatibility = Get-Content -Raw -LiteralPath (Join-Path $root '.codex-plugin/plugin.json') | ConvertFrom-Json
if ($manifest.name -ne $compatibility.name -or $manifest.version -ne $compatibility.version -or $compatibility.skills -ne './skills/') {
    throw 'Manifest plugin không nhất quán.'
}

$sections = 'Name','Description','Role','Input','Tools','Knowledge','Workflow','Decision Rules','Automation Rules','Output','Quality Checklist','Examples'
$support = 'references/business-rules.md','references/kpi-definitions.md','references/operating-guidelines.md','templates/input-template.md','templates/output-template.md','examples/example.md','scripts/.gitkeep'
$skills = @(Get-ChildItem -LiteralPath (Join-Path $root 'skills') -Directory)
if ($skills.Count -ne 10) { throw "Cần đúng 10 thư mục Skill, hiện có $($skills.Count)." }
foreach ($skill in $skills) {
    $entry = Get-Content -Raw -LiteralPath (Join-Path $skill.FullName 'SKILL.md')
    if ($entry -notmatch "(?s)^---\r?\nname: $($skill.Name)\r?\ndescription:.*?\r?\n---") {
        throw "Frontmatter không hợp lệ cho $($skill.Name)."
    }
    foreach ($section in $sections) {
        if ($entry -notmatch "(?m)^## $section\r?$") { throw "Thiếu mục $section ở $($skill.Name)." }
    }
    foreach ($file in $support) {
        if (!(Test-Path -LiteralPath (Join-Path $skill.FullName $file) -PathType Leaf)) {
            throw "Thiếu $file ở $($skill.Name)."
        }
        if ($file -ne 'scripts/.gitkeep' -and !$entry.Contains("($file)")) {
            throw "Thiếu liên kết $file ở $($skill.Name)."
        }
    }
}
$lead = [System.IO.File]::ReadAllText((Join-Path $root 'skills/facebook-ads-agent/SKILL.md'))
$routes = [regex]::Matches($lead, '(?m)^\| [1-7]\. [^|]+\| ([^|]+)\|')
$referenced = foreach ($route in $routes) {
    [regex]::Matches($route.Groups[1].Value, '\x60([a-z0-9-]+)\x60') | ForEach-Object { $_.Groups[1].Value }
}
$expected = $skills.Name | Where-Object { $_ -ne $manifest.name }
if ($routes.Count -ne 7 -or (Compare-Object ($referenced | Sort-Object -Unique) ($expected | Sort-Object))) {
    throw 'Tuyến điều phối chưa trỏ đúng 9 Skill.'
}
Write-Output 'OK: 1 Agent, 9 Skill, 7 bước và 2 manifest.'
