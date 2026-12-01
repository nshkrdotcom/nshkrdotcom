#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PORTFOLIO_FILE="${PORTFOLIO_SOURCE:-$PROJECT_DIR/config/portfolio.json}"
source "$PROJECT_DIR/scripts/lib/nshkr_categories.sh"
nshkr_load_category_config "$PROJECT_DIR/config/nshkr_categories.json"
README_OUTPUT="${README_OUTPUT:-$PROJECT_DIR/README.md}"

fetch_repos() {
    gh api --paginate "$1?per_page=100&type=public" | jq -ecs '
        if length > 0 and all(.[]; type == "array") then add else error("Invalid repository pages") end
    '
}

profile_repos=$(fetch_repos "users/nshkrdotcom/repos")
org_repos=$(fetch_repos "orgs/North-Shore-AI/repos")
inventory=$(printf '%s\n' "$profile_repos" "$org_repos" | jq -ecs add)
portfolio=$(jq -ec --slurpfile portfolio "$PORTFOLIO_FILE" --arg archive "$NSHKR_ARCHIVE_SLUG" \
    --arg other "$NSHKR_UNCATEGORIZED_SLUG" '
    $portfolio[0] as $policy |
    map(select(.private == false and .archived == false and .disabled != true and
        ((.topics // []) | index($archive) | not) and
        (.fork == false or (.full_name | ascii_downcase) == "nshkrdotcom/jido_integration")) |
        (.full_name | ascii_downcase) as $id |
        . + {id: $id, tier: $policy.tiers[$id], description: ($policy.descriptions[$id] // .description), category: (
            [.topics[]? | select(startswith("nshkr-") and . != $archive)] | sort | first // $other
        ), experimental: ($policy.tiers[$id] == null and (($policy.regular // []) | index($id) | not) and (((.topics // []) | index("experimental")) != null or
            .language == "Elixir" or (.full_name | ascii_downcase | startswith("north-shore-ai/"))))}) as $repos |
    {
        featured: [
            $policy.featured[] | select(.evidence.result == "pass" and
            (.evidence.check | type == "string" and length > 0) and
            ((.evidence.checked_at | try fromdateiso8601 catch null) as $checked | $checked != null and $checked <= now) and
            ((.evidence.expires_at | try fromdateiso8601 catch null) > now)) |
            . as $entry | $repos[] | select(.id == ($entry.repo | ascii_downcase)) | . + $entry
        ] | sort_by(-.stargazers_count, .id),
        repos: $repos
    }
' <<< "$inventory")

featured_rows=$(jq -r '
    .featured[] |
    "| [\(.name)](\(.html_url)) | [Hex](https://hex.pm/packages/\(.hex)) | \(.stargazers_count) | \(.summary | gsub("\\|"; "\\\\|")) |"
' <<< "$portfolio")

mapfile -t categories < <(jq -r '.repos[].category' <<< "$portfolio" | sort -u | nshkr_build_ordered_topics)
categories+=("$NSHKR_UNCATEGORIZED_SLUG")
index=""
atlas=""
for category in "${categories[@]}"; do
    name=$(nshkr_display_name_for_topic "$category")
    count=$(jq --arg category "$category" '[.repos[] | select(.category == $category)] | length' <<< "$portfolio")
    [[ "$count" -gt 0 ]] || continue
    rows=$(jq -r --arg category "$category" '
        [.featured[].id] as $featured |
        [.repos[] | select(.category == $category)] | sort_by(-.stargazers_count, .id) | .[] |
        .id as $id |
        "| [\(.full_name)](\(.html_url)) | \(.stargazers_count) | \(if $featured | index($id) then "Featured" elif .tier then "Tier \(.tier)" elif .experimental then "Experimental" else "" end) | \((.description // "") | gsub("[\r\n|]"; " ")) |"
    ' <<< "$portfolio")
    index+="| [$name](#category-$category) | $count |"$'\n'
    printf -v atlas '%s<a id="category-%s"></a>\n\n### %s\n\n| Repository | Stars | Status | Description |\n|---|---:|---|---|\n%s\n\n' "$atlas" "$category" "$name" "$rows"
done

featured_section=""
if [[ -n "$featured_rows" ]]; then
    printf -v featured_section '## Featured projects\n\n| Repository | Package | Stars | What it does |\n|---|---|---:|---|\n%s' "$featured_rows"
fi
tier_sections=$(jq -r '
    .repos | map(select(.tier != null)) | group_by(.tier) | .[] |
    "### Tier \(.[0].tier) — \(["Recently maintained", "Regular projects", "Other projects"][.[0].tier - 1])\n\n" +
    (sort_by(-.stargazers_count, .id) | map("[\(.name)](\(.html_url))") | join(" · "))
' <<< "$portfolio")
template=$(cat "$PROJECT_DIR/templates/README.template.md")
output="${template//\{\{FEATURED_SECTION\}\}/${featured_section//&/\\&}}"
output="${output//\{\{TIERS\}\}/${tier_sections//&/\\&}}"
output="${output//\{\{CATEGORY_OVERVIEW\}\}/${index//&/\&}}"
output="${output//\{\{ATLAS\}\}/${atlas//&/\&}}"

expected=$(jq -r --arg archive "$NSHKR_ARCHIVE_SLUG" '
    .[] | select(.private == false and .archived == false and .disabled != true) |
    .full_name as $name |
    select(.fork == false or ($name | ascii_downcase) == "nshkrdotcom/jido_integration") |
    select(all(.topics[]?; . != $archive)) | $name | ascii_downcase
' <<< "$inventory" | sort -u)
actual=$(sed -n '/<!-- ATLAS START -->/,/<!-- ATLAS END -->/s@^| \[[^]]*\](https://github.com/\([^)]*\)).*@\1@p' <<< "$output" | tr '[:upper:]' '[:lower:]' | sort)
diff -u --label 'eligible GitHub repositories' --label 'rendered atlas' <(printf '%s\n' "$expected") <(printf '%s\n' "$actual")
printf '%s\n' "$output" > "$README_OUTPUT"
