#!/bin/sh
# Turns what is on master into cards on the docs site. Runs from cron on a
# machine inside the network, because that is where the model is; GitHub only
# checks the format. Nothing outside can start it: it pulls, it is never called.
#
#   */5 * * * * flock -n /tmp/agents-sync.lock $HOME/agents-sync/IndustrialClaw/.github/scripts/sync_docsite.sh >>$HOME/agents-sync/sync.log 2>&1
#
# ~/agents-sync/ holds a clone of this repo (IndustrialClaw), a clone of the docs
# site on its deploy branch (DocSite, with push rights) and env:
#   AGENTS_LLM_URL=http://host:8000/v1   AGENTS_LLM_MODEL=name   [AGENTS_LLM_KEY=...]
set -eu
cd "${AGENTS_SYNC_DIR:-$HOME/agents-sync}"
set -a; . ./env; set +a

git -C IndustrialClaw pull -q --ff-only
git -C DocSite pull -q --ff-only
python3 -B IndustrialClaw/.github/scripts/agents_ci.py catalog DocSite/src/data/agents.json >/dev/null

cd DocSite
git add src/data/agents.json
git diff --cached --quiet && exit 0
git -c user.name="IndustrialClaw CI" -c user.email="ci@industrialclaw.invalid" \
  commit -q -m "docs(agents): sync the catalog with IndustrialClaw@$(git -C ../IndustrialClaw rev-parse --short=8 HEAD)"
git push -q
echo "$(date -Is) pushed $(git rev-parse --short HEAD)"
