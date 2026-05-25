# validate_modules.ps1
# Purpose : Verify every MindForge module .md file contains all 13 required sections.
# Usage   : pwsh tools/validate_modules.ps1  (run from repo root)
#           powershell.exe tools/validate_modules.ps1
# Exit 0  : All files valid.
# Exit 1  : One or more files are missing required sections.

$ErrorActionPreference = 'Stop'

# Resolve repo root from this script's location
$repoRoot = Split-Path -Parent $PSScriptRoot

# Module folders to validate
$moduleFolders = @(
    'frameworks',
    'decision_models',
    'analysis_modes',
    'critique_loops',
    'problem_decomposition',
    'mental_models',
    'workflows'
)

# 13 required checks: 3 title-level patterns + 10 H2 section headers
# Each entry is a regex pattern matched against the full file content.
$requiredSections = [ordered]@{
    'H1 title (# )'                       = '^# '
    '**Category:** line'                   = '^\*\*Category:\*\*'
    '**One-Line Description:** line'       = '^\*\*One-Line Description:\*\*'
    '## When to Use'                       = '^## When to Use'
    '## When Not to Use'                   = '^## When Not to Use'
    '## Explanation'                       = '^## Explanation'
    '## Prompt Template'                   = '^## Prompt Template'
    '## Input Variables'                   = '^## Input Variables'
    '## Example Input'                     = '^## Example Input'
    '## Example Output'                    = '^## Example Output'
    '## Quality Checklist'                 = '^## Quality Checklist'
    '## Limitations'                       = '^## Limitations'
    '## Compatible Modules'                = '^## Compatible Modules'
}

$totalFiles  = 0
$validFiles  = 0
$invalidFiles = 0
$anyFailure  = $false

foreach ($folder in $moduleFolders) {
    $folderPath = Join-Path $repoRoot $folder
    if (-not (Test-Path $folderPath)) {
        Write-Host "WARNING: folder not found - $folderPath" -ForegroundColor Yellow
        continue
    }

    $mdFiles = Get-ChildItem -Path $folderPath -Filter '*.md' -Recurse -File
    foreach ($file in $mdFiles) {
        $totalFiles++
        $content = Get-Content -Path $file.FullName -Encoding UTF8 -Raw
        if (-not $content) { $content = '' }

        $missing = @()
        foreach ($label in $requiredSections.Keys) {
            # Workflows are composition templates - their prompt template is the example, no standalone Example Output section
            if ($folder -eq 'workflows' -and $label -eq '## Example Output') { continue }
            $pattern = $requiredSections[$label]
            if ($content -notmatch "(?m)$pattern") {
                $missing += $label
            }
        }

        $relativePath = $file.FullName.Substring($repoRoot.Length).TrimStart('\', '/')

        if ($missing.Count -eq 0) {
            $validFiles++
            Write-Host "  OK  $relativePath" -ForegroundColor Green
        } else {
            $invalidFiles++
            $anyFailure = $true
            Write-Host "  FAIL  $relativePath" -ForegroundColor Red
            foreach ($m in $missing) {
                Write-Host "        missing: $m" -ForegroundColor Yellow
            }
        }
    }
}

Write-Host ''
Write-Host ("Results: {0} checked, {1} valid, {2} invalid" -f $totalFiles, $validFiles, $invalidFiles)

if ($anyFailure) {
    exit 1
} else {
    exit 0
}
