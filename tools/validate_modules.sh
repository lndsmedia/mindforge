#!/usr/bin/env bash
# validate_modules.sh
# Purpose : Verify every MindForge module .md file contains all 13 required sections.
# Usage   : bash tools/validate_modules.sh  (run from repo root)
#           chmod +x tools/validate_modules.sh && ./tools/validate_modules.sh
# Exit 0  : All files valid.
# Exit 1  : One or more files are missing required sections.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

MODULE_FOLDERS=(
    frameworks
    decision_models
    analysis_modes
    critique_loops
    problem_decomposition
    mental_models
    workflows
)

# 13 required checks: 3 title-level patterns + 10 H2 section headers
# Associative array: label -> grep BRE pattern (matched with -m for multiline)
declare -A REQUIRED_SECTIONS=(
    ["H1 title (# )"]="^# "
    ["**Category:** line"]="^\*\*Category:\*\*"
    ["**One-Line Description:** line"]="^\*\*One-Line Description:\*\*"
    ["## When to Use"]="^## When to Use"
    ["## When Not to Use"]="^## When Not to Use"
    ["## Explanation"]="^## Explanation"
    ["## Prompt Template"]="^## Prompt Template"
    ["## Input Variables"]="^## Input Variables"
    ["## Example Input"]="^## Example Input"
    ["## Example Output"]="^## Example Output"
    ["## Quality Checklist"]="^## Quality Checklist"
    ["## Limitations"]="^## Limitations"
    ["## Compatible Modules"]="^## Compatible Modules"
)

# Ordered list of labels so output is deterministic
SECTION_ORDER=(
    "H1 title (# )"
    "**Category:** line"
    "**One-Line Description:** line"
    "## When to Use"
    "## When Not to Use"
    "## Explanation"
    "## Prompt Template"
    "## Input Variables"
    "## Example Input"
    "## Example Output"
    "## Quality Checklist"
    "## Limitations"
    "## Compatible Modules"
)

total_files=0
valid_files=0
invalid_files=0
any_failure=0

for folder in "${MODULE_FOLDERS[@]}"; do
    folder_path="$REPO_ROOT/$folder"
    if [ ! -d "$folder_path" ]; then
        echo "WARNING: folder not found - $folder_path"
        continue
    fi

    while IFS= read -r -d '' file; do
        total_files=$(( total_files + 1 ))
        relative_path="${file#$REPO_ROOT/}"
        missing=()

        for label in "${SECTION_ORDER[@]}"; do
            # Workflows are composition templates; the prompt template IS the example
            if [ "$folder" = "workflows" ] && [ "$label" = "## Example Output" ]; then
                continue
            fi
            pattern="${REQUIRED_SECTIONS[$label]}"
            if ! grep -qE "$pattern" "$file"; then
                missing+=("$label")
            fi
        done

        if [ ${#missing[@]} -eq 0 ]; then
            valid_files=$(( valid_files + 1 ))
            echo "  OK  $relative_path"
        else
            invalid_files=$(( invalid_files + 1 ))
            any_failure=1
            echo "  FAIL  $relative_path"
            for m in "${missing[@]}"; do
                echo "        missing: $m"
            done
        fi
    done < <(find "$folder_path" -name '*.md' -type f -print0 | sort -z)
done

echo ""
echo "Results: $total_files checked, $valid_files valid, $invalid_files invalid"

exit $any_failure
