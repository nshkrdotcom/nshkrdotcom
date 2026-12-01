#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT
mkdir "$scratch/bin"

cat > "$scratch/bin/gh" <<'MOCK'
#!/usr/bin/env bash
set -euo pipefail
case "$*" in
    *users/nshkrdotcom/repos*)
        printf '%s\n' \
            '[{"full_name":"nshkrdotcom/experimental_demo","name":"experimental_demo","html_url":"https://github.com/nshkrdotcom/experimental_demo","private":false,"archived":false,"fork":false,"language":"Elixir","stargazers_count":999,"topics":["nshkr-ai-infra"]}]' \
            '[{"full_name":"nshkrdotcom/claude_agent_sdk","name":"claude_agent_sdk","html_url":"https://github.com/nshkrdotcom/claude_agent_sdk","private":false,"archived":false,"fork":false,"language":"Elixir","stargazers_count":39,"topics":["nshkr-ai-sdk"]}]'
        ;;
    *orgs/North-Shore-AI/repos*)
        printf '%s\n' '[{"full_name":"North-Shore-AI/org_demo","name":"org_demo","html_url":"https://github.com/North-Shore-AI/org_demo","private":false,"archived":false,"fork":false,"language":"Python","stargazers_count":0,"topics":[]}]'
        ;;
    *) exit 1 ;;
esac
MOCK
chmod +x "$scratch/bin/gh"

PATH="$scratch/bin:$PATH" README_OUTPUT="$scratch/README.md" bash "$root/scripts/build_readme.sh"
python3 - "$scratch/README.md" <<'PY'
from pathlib import Path
import sys

readme = Path(sys.argv[1]).read_text()
featured = readme.split("## Featured", 1)[1].split("## ", 1)[0]
experimental = readme.split("## Experimental", 1)[1]
assert "claude_agent_sdk" in featured and "39" in featured
assert "experimental_demo" not in featured
assert "experimental_demo" in experimental and "org_demo" in experimental
assert "claude_agent_sdk" not in experimental
assert "{{" not in readme
PY
