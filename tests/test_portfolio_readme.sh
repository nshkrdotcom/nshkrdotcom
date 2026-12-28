#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT
mkdir "$scratch/bin"
cat > "$scratch/policy.json" <<'JSON'
{
  "regular": ["nshkrdotcom/experimental_demo"],
  "tiers": {"nshkrdotcom/claude_agent_sdk": 2},
  "featured": [
    {
      "repo": "nshkrdotcom/claude_agent_sdk",
      "hex": "claude_agent_sdk",
      "summary": "SDK & tools",
      "evidence": {
        "result": "pass",
        "check": "Fixture",
        "checked_at": "1999-01-01T00:00:00Z",
        "expires_at": "2099-01-01T00:00:00Z"
      }
    },
    {
      "repo": "nshkrdotcom/experimental_demo",
      "hex": "experimental_demo",
      "summary": "Expired",
      "evidence": {
        "result": "pass",
        "check": "Fixture",
        "checked_at": "1999-01-01T00:00:00Z",
        "expires_at": "2000-01-01T00:00:00Z"
      }
    }
  ]
}
JSON

cat > "$scratch/bin/gh" <<'MOCK'
#!/usr/bin/env bash
set -euo pipefail
case "$*" in
    *users/nshkrdotcom/repos*)
        printf '%s\n' \
            '[{"full_name":"nshkrdotcom/experimental_demo","name":"experimental_demo","description":"Research & development","html_url":"https://github.com/nshkrdotcom/experimental_demo","private":false,"archived":false,"fork":false,"language":"Elixir","stargazers_count":999,"pushed_at":"2026-12-20T00:00:00Z","topics":["nshkr-ai-infra","experimental"]}]' \
            '[{"full_name":"nshkrdotcom/claude_agent_sdk","name":"claude_agent_sdk","description":"Agent SDK","html_url":"https://github.com/nshkrdotcom/claude_agent_sdk","private":false,"archived":false,"fork":false,"language":"Elixir","stargazers_count":39,"pushed_at":"2026-12-27T00:00:00Z","topics":["nshkr-ai-sdk"]}]'
        ;;
    *orgs/North-Shore-AI/repos*)
        printf '%s\n' \
            '[{"full_name":"North-Shore-AI/untagged_demo","name":"untagged_demo","html_url":"https://github.com/North-Shore-AI/untagged_demo","private":false,"archived":false,"fork":false,"language":"Python","stargazers_count":0,"pushed_at":"2026-12-10T00:00:00Z","topics":[]}]' \
            '[{"full_name":"North-Shore-AI/tagged_demo","name":"tagged_demo","description":"Crucible eval","html_url":"https://github.com/North-Shore-AI/tagged_demo","private":false,"archived":false,"fork":false,"language":"Elixir","stargazers_count":5,"pushed_at":"2026-12-22T00:00:00Z","topics":["nshkr-research"]}]'
        ;;
    *) exit 1 ;;
esac
MOCK
chmod +x "$scratch/bin/gh"

PATH="$scratch/bin:$PATH" PORTFOLIO_SOURCE="$scratch/policy.json" README_OUTPUT="$scratch/README.md" bash "$root/scripts/build_readme.sh"
python3 - "$scratch/README.md" <<'PY'
from pathlib import Path
import re
import sys

readme = Path(sys.argv[1]).read_text(encoding="utf-8")
lower = readme.lower()

assert "<picture>" in readme
assert "assets/nshkr-banner-dark.svg" in readme
assert "assets/nshkr-banner-light.svg" in readme
assert "SDK & tools" in readme
assert "Research & development" in readme
assert "## Recent Activity" in readme
assert "## Seven Frontiers" in readme
assert "## Selected Private Systems Work" in readme
assert "## Open Research" in readme
assert "## Project Tiers" in readme
assert "<details>\n<summary>Browse all 3 repositories by category</summary>" in readme

atlas = readme.split("<!-- ATLAS START -->", 1)[1].split("<!-- ATLAS END -->", 1)[0]
assert "claude_agent_sdk" in atlas
assert "experimental_demo" in atlas
assert "tagged_demo" in atlas
assert "untagged_demo" not in readme
assert "| 999 |  | Research & development |" in atlas

assert "{{" not in readme
assert "—" not in readme
assert "living field log" not in lower
for dead in ("nsai.online", "nsai.space", "nsai.store"):
    assert dead not in lower, f"Dead domain found: {dead}"
for forbidden in ("soul_eq", "souleq", "atrillion", "tessera", "medlum_private"):
    assert forbidden not in lower, f"Forbidden term found: {forbidden}"
assert not re.search(r"\bnda\b", lower), "Forbidden word found"
print("Profile README tests passed.")
PY
