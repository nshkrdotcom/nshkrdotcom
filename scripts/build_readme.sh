#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PORTFOLIO_FILE="${PORTFOLIO_SOURCE:-$PROJECT_DIR/config/portfolio.json}"
FRONTIERS_FILE="${FRONTIERS_SOURCE:-$PROJECT_DIR/config/frontiers.json}"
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

portfolio=$(jq -ec \
    --slurpfile portfolio "$PORTFOLIO_FILE" \
    --slurpfile frontiers "$FRONTIERS_FILE" \
    --arg archive "$NSHKR_ARCHIVE_SLUG" '
    $portfolio[0] as $policy |
    ($frontiers[0].language_overrides // {}) as $lang_overrides |
    map(
        select(
            .private == false and .archived == false and .disabled != true and
            ((.topics // []) | index($archive) | not) and
            ((.topics // []) | any(startswith("nshkr-") and . != $archive)) and
            (.fork == false or (.full_name | ascii_downcase) == "nshkrdotcom/jido_integration")
        ) |
        (.full_name | ascii_downcase) as $id |
        . + {
            id: $id,
            tier: $policy.tiers[$id],
            description: ($policy.descriptions[$id] // .description // ""),
            display_language: ($lang_overrides[$id] // .language // "Mixed"),
            pushed_date: ((.pushed_at // .updated_at // "") | .[0:10]),
            category: ([.topics[]? | select(startswith("nshkr-") and . != $archive)] | sort | first),
            experimental: (
                $policy.tiers[$id] == null and
                (($policy.regular // []) | index($id) | not) and
                (((.topics // []) | index("experimental")) != null or
                 .language == "Elixir" or
                 (.full_name | ascii_downcase | startswith("north-shore-ai/")))
            )
        }
    ) as $repos |
    {
        featured: [
            $policy.featured[] | select(
                .evidence.result == "pass" and
                (.evidence.check | type == "string" and length > 0) and
                ((.evidence.checked_at | try fromdateiso8601 catch null) as $checked | $checked != null and $checked <= now) and
                ((.evidence.expires_at | try fromdateiso8601 catch null) > now)
            ) |
            . as $entry | $repos[] | select(.id == ($entry.repo | ascii_downcase)) | . + $entry
        ] | sort_by(-.stargazers_count, .id),
        repos: $repos
    }
' <<< "$inventory")

repo_count=$(jq '.repos | length' <<< "$portfolio")
tiered_count=$(jq '[.repos[] | select(.tier != null)] | length' <<< "$portfolio")
total_stars=$(jq '[.repos[].stargazers_count] | add // 0' <<< "$portfolio")
latest_name=$(jq -r '(.repos | sort_by(.pushed_at // "") | reverse | .[0].name) // ""' <<< "$portfolio")
latest_url=$(jq -r '(.repos | sort_by(.pushed_at // "") | reverse | .[0].html_url) // ""' <<< "$portfolio")
latest_date=$(jq -r '(.repos | sort_by(.pushed_at // "") | reverse | .[0].pushed_date) // ""' <<< "$portfolio")

latest_cell="N/A"
if [[ -n "$latest_name" ]]; then
    latest_cell="[$latest_name]($latest_url) · \`$latest_date\`"
fi

activity_line="${repo_count} public repos (\`nshkr-*\`) · ${tiered_count} tiered libraries (★ ${total_stars}) · latest push: ${latest_cell}"

recent_activity=$(python3 - <(printf '%s' "$portfolio") <<'PY'
import json
import re
import sys

with open(sys.argv[1], encoding="utf-8") as fh:
    data = json.load(fh)
featured_ids = {f["id"] for f in data.get("featured", [])}
repos = sorted(
    data.get("repos", []),
    key=lambda r: (r.get("pushed_at") or "", r.get("stargazers_count") or 0, r.get("id") or ""),
    reverse=True,
)[:8]

def first_sentence(text: str, limit: int = 148) -> str:
    clean = re.sub(r"[\r\n|]+", " ", (text or "")).strip()
    clean = re.sub(r"\s+", " ", clean)
    if not clean:
        return ""
    # Split on sentence-ending punctuation followed by whitespace and an uppercase word (avoids mix.exs, v0.2, etc.).
    parts = re.split(r"(?<=[.!?])\s+(?=[A-Z])", clean, maxsplit=1)
    sent = parts[0].strip()
    if len(sent) > limit:
        cut = sent[: limit - 3].rsplit(" ", 1)[0].rstrip(" ,;:-")
        sent = cut + "..."
    return sent

lines = []
for r in repos:
    rid = r["id"]
    if rid in featured_ids:
        status = "Featured"
    elif r.get("tier") is not None:
        status = f"Tier {r['tier']}"
    elif r.get("category") == "nshkr-research":
        status = "Research"
    elif r.get("experimental"):
        status = "Experimental"
    else:
        status = "Active"
    summary = first_sentence(r.get("description") or "")
    meta = f"`{r['display_language']}` · {status} · `{r['pushed_date']}`"
    if summary:
        lines.append(f"- **[{r['name']}]({r['html_url']})** ({meta}): {summary}")
    else:
        lines.append(f"- **[{r['name']}]({r['html_url']})** ({meta})")
print("\n".join(lines))
PY
)

frontier_rows=$(jq -r --slurpfile fcfg "$FRONTIERS_FILE" '
    .repos as $repos |
    ($repos | map({(.id): .}) | add // {}) as $by_id |
    $fcfg[0].frontiers[] |
    . as $f |
    ([ $repos[] | . as $r | select(
        (($f.match_repos // []) | index($r.id) != null) or
        (($f.match_categories // []) | index($r.category) != null)
    ) ] | length) as $count |
    ([ ($f.highlights // [])[] | ($by_id[.] // null) | select(. != null) | "[\(.name)](\(.html_url))" ] | join(" · ")) as $hl |
    "| **\(.title)** | `\(.languages)` | \($count) | \($hl) |"
' <<< "$portfolio")

frontiers_table=$(printf '| Frontier | Stack | Repos | Highlights |\n|---|---|---:|---|\n%s' "$frontier_rows")

featured_line=$(jq -r '
    if (.featured | length) > 0 then
        "**Featured Hex release:** " +
        (.featured | map("[\(.name)](\(.html_url)) ([Hex](https://hex.pm/packages/\(.hex))) - \(.summary)") | join(" · "))
    else
        ""
    end
' <<< "$portfolio")

tier_sections=$(jq -r '
    [.repos | map(select(.tier != null)) | group_by(.tier)[] |
    "### Tier \(.[0].tier): \(["Recently maintained", "Regular projects", "Other projects"][.[0].tier - 1])\n\n" +
    (sort_by(-.stargazers_count, .id) | map("[\(.name)](\(.html_url))") | join(" · "))] | join("\n\n")
' <<< "$portfolio")

mapfile -t categories < <(jq -r '.repos[].category' <<< "$portfolio" | sort -u | nshkr_build_ordered_topics)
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

export ACTIVITY_LINE_VAL="$activity_line"
export RECENT_VAL="$recent_activity"
export FRONTIERS_VAL="$frontiers_table"
export FEATURED_VAL="$featured_line"
export TIERS_VAL="$tier_sections"
export REPO_COUNT_VAL="$repo_count"
export INDEX_VAL="${index%$'\n'}"
export ATLAS_VAL="${atlas%$'\n'}"

output=$(python3 - "$PROJECT_DIR/templates/README.template.md" <<'PY'
import os
import sys
from pathlib import Path

tpl = Path(sys.argv[1]).read_text(encoding="utf-8")
replacements = {
    "{{ACTIVITY_LINE}}": os.environ["ACTIVITY_LINE_VAL"],
    "{{RECENT_ACTIVITY}}": os.environ["RECENT_VAL"],
    "{{FRONTIERS}}": os.environ["FRONTIERS_VAL"],
    "{{FEATURED_LINE}}": os.environ["FEATURED_VAL"],
    "{{TIERS}}": os.environ["TIERS_VAL"],
    "{{REPO_COUNT}}": os.environ["REPO_COUNT_VAL"],
    "{{CATEGORY_OVERVIEW}}": os.environ["INDEX_VAL"],
    "{{ATLAS}}": os.environ["ATLAS_VAL"],
}
for token, value in replacements.items():
    tpl = tpl.replace(token, value)
# Collapse any excess blank lines when FEATURED_LINE is empty.
while "\n\n\n" in tpl:
    tpl = tpl.replace("\n\n\n", "\n\n")
sys.stdout.write(tpl)
PY
)

expected=$(jq -r --arg archive "$NSHKR_ARCHIVE_SLUG" '
    .[] | select(.private == false and .archived == false and .disabled != true) |
    .full_name as $name |
    select(.fork == false or ($name | ascii_downcase) == "nshkrdotcom/jido_integration") |
    select((.topics // []) | index($archive) | not) |
    select((.topics // []) | any(startswith("nshkr-") and . != $archive)) |
    $name | ascii_downcase
' <<< "$inventory" | sort -u)
actual=$(sed -n '/<!-- ATLAS START -->/,/<!-- ATLAS END -->/s@^| \[[^]]*\](https://github.com/\([^)]*\)).*@\1@p' <<< "$output" | tr '[:upper:]' '[:lower:]' | sort)
diff -u --label 'eligible GitHub repositories' --label 'rendered atlas' <(printf '%s\n' "$expected") <(printf '%s\n' "$actual")
printf '%s\n' "$output" > "$README_OUTPUT"
