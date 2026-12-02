#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT
mkdir "$scratch/bin"
cat > "$scratch/policy.json" <<'JSON'
{"regular":["nshkrdotcom/experimental_demo"],"featured":[{"repo":"nshkrdotcom/claude_agent_sdk","hex":"claude_agent_sdk","summary":"SDK & tools","evidence":{"result":"pass","check":"Fixture","checked_at":"1999-01-01T00:00:00Z","expires_at":"2099-01-01T00:00:00Z"}},{"repo":"nshkrdotcom/experimental_demo","hex":"experimental_demo","summary":"Expired","evidence":{"result":"pass","check":"Fixture","checked_at":"1999-01-01T00:00:00Z","expires_at":"2000-01-01T00:00:00Z"}}]}
JSON

cat > "$scratch/bin/gh" <<'MOCK'
#!/usr/bin/env bash
set -euo pipefail
case "$*" in
    *users/nshkrdotcom/repos*)
        printf '%s\n' \
            '[{"full_name":"nshkrdotcom/experimental_demo","name":"experimental_demo","description":"Research & development","html_url":"https://github.com/nshkrdotcom/experimental_demo","private":false,"archived":false,"fork":false,"language":"Elixir","stargazers_count":999,"topics":["nshkr-ai-infra","experimental"]}]' \
            '[{"full_name":"nshkrdotcom/claude_agent_sdk","name":"claude_agent_sdk","html_url":"https://github.com/nshkrdotcom/claude_agent_sdk","private":false,"archived":false,"fork":false,"language":"Elixir","stargazers_count":39,"topics":["nshkr-ai-sdk"]}]'
        ;;
    *orgs/North-Shore-AI/repos*)
        printf '%s\n' '[{"full_name":"North-Shore-AI/org_demo","name":"org_demo","html_url":"https://github.com/North-Shore-AI/org_demo","private":false,"archived":false,"fork":false,"language":"Python","stargazers_count":0,"topics":[]}]'
        ;;
    *) exit 1 ;;
esac
MOCK
chmod +x "$scratch/bin/gh"

PATH="$scratch/bin:$PATH" PORTFOLIO_SOURCE="$scratch/policy.json" README_OUTPUT="$scratch/README.md" bash "$root/scripts/build_readme.sh"
python3 - "$scratch/README.md" <<'PY'
from pathlib import Path
import sys

readme = Path(sys.argv[1]).read_text()
featured = readme.split("## Featured", 1)[1].split("## ", 1)[0]
atlas = readme.split("<!-- ATLAS START -->", 1)[1]
assert "claude_agent_sdk" in featured and "39" in featured
assert "SDK & tools" in featured
assert "experimental_demo" not in featured
assert "experimental_demo" in atlas and "org_demo" in atlas
assert "| 999 |  | Research & development |" in atlas
assert "claude_agent_sdk" in atlas and "Other Projects" in atlas
assert "{{" not in readme
PY
