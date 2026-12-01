#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PORTFOLIO_FILE="$PROJECT_DIR/config/portfolio.json"
README_OUTPUT="${README_OUTPUT:-$PROJECT_DIR/README.md}"

fetch_repos() {
    gh api --paginate "$1?per_page=100&type=public" | jq -ecs '
        if length > 0 and all(.[]; type == "array") then add else error("Invalid repository pages") end
    '
}

profile_repos=$(fetch_repos "users/nshkrdotcom/repos")
org_repos=$(fetch_repos "orgs/North-Shore-AI/repos")
portfolio=$(printf '%s\n' "$profile_repos" "$org_repos" | jq -ecs --slurpfile portfolio "$PORTFOLIO_FILE" '
    $portfolio[0] as $policy |
    ($policy.experimental | map(ascii_downcase)) as $experimental |
    ($policy.experimental_owners | map(ascii_downcase)) as $experimental_owners |
    ($policy.featured | map(.repo | ascii_downcase)) as $featured |
    (add | map(. + {id: (.full_name | ascii_downcase)} |
        select(.private == false and .archived == false and .disabled != true and
            (.topics | index("nshkr-archive") | not) and
            (.fork == false or (.id as $id | $experimental | index($id) != null))))) as $repos |
    {
        featured: [
            $policy.featured[] as $entry |
            ($entry.repo | ascii_downcase) as $id |
            $repos[] | select(.id == $id) | . + $entry
        ],
        experimental: [
            $repos[] |
            .id as $id | (.id | split("/")[0]) as $owner | .language as $language |
            select(($featured | index($id) | not) and (
                ($experimental | index($id)) or
                (.topics | index("experimental")) or
                ($experimental_owners | index($owner)) or
                ($policy.experimental_languages | index($language))
            ))
        ]
    }
')

featured_rows=$(jq -r '
    .featured[] |
    "| [\(.name)](\(.html_url)) | [Hex](https://hex.pm/packages/\(.hex)) | \(.stargazers_count) | \(.summary | gsub("\\|"; "\\\\|")) |"
' <<< "$portfolio")

experimental_links=$(jq -r '
    .experimental | group_by(.id | split("/")[0]) |
    map(sort_by(-.stargazers_count, .id) |
        (.[0].full_name | split("/")[0]) as $owner |
        "**\($owner)**\n\n<sub>" +
        (map("[\(.name)](\(.html_url))") | join(" · ")) + "</sub>"
    ) | join("\n\n")
' <<< "$portfolio")

template=$(cat "$PROJECT_DIR/templates/README.template.md")
output="${template//\{\{FEATURED_ROWS\}\}/${featured_rows//&/\\&}}"
output="${output//\{\{EXPERIMENTAL_LINKS\}\}/${experimental_links//&/\\&}}"
printf '%s\n' "$output" > "$README_OUTPUT"
