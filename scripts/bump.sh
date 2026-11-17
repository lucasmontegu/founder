#!/usr/bin/env bash
# Sube cada fuente fijada al último commit de su repo. Revisa el diff antes de hacer push:
# ese review es el control de qué entra a tu stack.
set -euo pipefail
cd "$(dirname "$0")/.."
python3 - <<'PY'
import json, subprocess, re
f = ".claude-plugin/marketplace.json"
m = json.load(open(f))
cache = {}
def head(repo):
    if repo not in cache:
        cache[repo] = subprocess.check_output(
            ["gh", "api", f"repos/{repo}/commits/HEAD", "--jq", ".sha"], text=True).strip()
    return cache[repo]
for p in m["plugins"]:
    s = p["source"]
    if not isinstance(s, dict) or "sha" not in s:
        continue
    repo = s.get("repo") or re.sub(r"^https://github.com/|\.git$", "", s["url"])
    new = head(repo)
    if new != s["sha"]:
        print(f"{p['name']}: {s['sha'][:7]} -> {new[:7]}  https://github.com/{repo}/compare/{s['sha'][:7]}...{new[:7]}")
        s["sha"] = new
json.dump(m, open(f, "w"), indent=2, ensure_ascii=False)
PY
