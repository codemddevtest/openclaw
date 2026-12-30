#!/usr/bin/env bash
root="$(pwd)"
target="${1:-all}"
status=0
mkdir -p "$root/codemd-reports" "$root/.codemd/test-results"
if [ "$target" = "finalize" ]; then
  if [ ! -f "$root/.codemd/test-results/0.exit" ]; then if [ -f "$root/.codemd/test-results/0.started" ]; then echo "CODEMD_TIMEOUT 0"; else echo "CODEMD_NOT_REACHED 0"; fi; echo "CODEMD_RESULT 0 124"; else code="$(cat "$root/.codemd/test-results/0.exit")"; fi
  exit "$status"
fi
codemd_base_paths=(.agents/skills/release-openclaw-maintainer/references/publication-recovery.md apps/linux/src-tauri/linux.desktop.hbs apps/linux/src-tauri/tauri.conf.json docs/cli/plugins/uninstall-and-update.md docs/cli/wiki.md docs/gateway/config-agents/heartbeat-compaction-and-streaming.md docs/install/updating/automatic-updates.md docs/plugins/manage-plugins.md docs/reference/database-schemas/integrity-and-recovery.md docs/tools/exec.md extensions/acpx/src/harness-attempt.ts extensions/browser/chrome-extension/background.js extensions/browser/chrome-extension/modules/relay-command-handler.d.ts extensions/browser/chrome-extension/modules/relay-command-handler.js extensions/browser/chrome-extension/modules/tab-access.d.ts extensions/browser/chrome-extension/modules/tab-access.js extensions/codex/src/app-server/attempt-steering.ts extensions/codex/src/app-server/context-engine-history.ts extensions/codex/src/app-server/run-attempt-context.ts extensions/codex/src/app-server/run-attempt-prompt-continuity.ts extensions/codex/src/app-server/run-attempt-prompt.ts extensions/codex/src/app-server/run-attempt-start.ts extensions/codex/src/app-server/thread-lifecycle-types.ts extensions/codex/src/app-server/turn-params.ts extensions/mattermost/src/mattermost/monitor-onchar.ts extensions/mattermost/src/mattermost/monitor-posts.ts extensions/mattermost/src/mattermost/monitor.ingress-debounce.test-support.ts extensions/mattermost/src/mattermost/monitor.ts extensions/memory-wiki/src/cli.ts extensions/memory-wiki/src/query-memory-provider.ts extensions/memory-wiki/src/query-shared-memory.ts extensions/minimax/src/minimax-web-search-provider.runtime.ts extensions/telegram/src/bot-message-dispatch-draft.ts extensions/telegram/src/bot-message-dispatch-progress.ts packages/ai/src/providers/openai-responses-terminal-usage.ts packages/media-core/src/attachment-classify.ts scripts/crabbox-staging-writer-owner.mts scripts/crabbox-staging-writer.mts scripts/install-cli.sh scripts/notify-discord-release.sh scripts/perf/agent-validation-capture-measure.mjs scripts/perf/session-cycle-sampler.mjs scripts/perf/usage-refresh-owner-measure.mjs scripts/plugin-clawhub-recovery.mjs scripts/prepare-protocol-validators.mjs scripts/prepublish-plugin-registry-artifact.mjs src/agents/cli-runner/cli-run-settlement.ts src/agents/command/post-run.ts src/agents/command/run-embedded-attempt.ts src/agents/embedded-agent-runner/result.types.ts src/agents/pty-keys.ts src/agents/run-termination.ts src/agents/sandbox/fs-bridge-stat-parse.ts src/agents/sandbox/remote-fs-bridge.ts src/agents/session-maintenance/run.ts src/auto-reply/reply/agent-runner-memory.types.ts src/auto-reply/reply/preflight-stall.ts src/commands/doctor-session-transcripts.ts src/daemon/service-audit-systemd.ts src/gateway/agent-turn/agent-run-dispatch-outcome.ts src/gateway/agent-turn/agent-run-dispatch.ts src/gateway/server-methods/agent.sessions-and-models.test-utils.ts src/gateway/server-methods/cron-input-validation.ts src/gateway/server-methods/cron.ts src/infra/sqlite-user-version.ts src/infra/state-migrations.plugin-doctor.ts src/plugins/provider-login-options.ts src/plugins/update-attempt.ts src/plugins/update-installed.ts src/plugins/update-source.ts src/process/linux-exec-cgroup-startup.ts src/process/linux-exec-cgroup.ts src/state/openclaw-database-preflight.messages.ts src/state/openclaw-state-db-contract.ts ui/src/pages/chat/components/chat-details-process-row.tsx ui/src/pages/chat/components/chat-details-processes.tsx ui/src/pages/plugins/overview.tsx)
codemd_base_put() (
  cd "$root" || exit 1
  export GIT_LITERAL_PATHSPECS=1
  list="$(mktemp)" || exit 1
  trap 'rm -f -- "$list"' EXIT
  git ls-tree -z --name-only "$1" -- "${codemd_base_paths[@]}" >"$list" 2>/dev/null || exit 1
  present=()
  while IFS= read -r -d "" p; do present+=("$p"); done <"$list"
  git rm -r -f --cached --quiet --ignore-unmatch -- "${codemd_base_paths[@]}" >/dev/null 2>&1
  rm -f -- "${codemd_base_paths[@]}" 2>/dev/null
  [ "${#present[@]}" -eq 0 ] || git checkout --quiet "$1" -- "${present[@]}" 2>/dev/null
)
codemd_base_run() {
  local index="$1" folder="$2" command="$3" out bcode
  if ! git -C "$root" cat-file -e 07fb1b35efe641e95efdd75729992f14d7abbd8a^{commit} 2>/dev/null && ! git -C "$root" fetch --no-tags --quiet --depth=1 origin 07fb1b35efe641e95efdd75729992f14d7abbd8a >/dev/null 2>&1; then echo "CODEMD_BASE $index unavailable"; return 0; fi
  if ! codemd_base_put 07fb1b35efe641e95efdd75729992f14d7abbd8a; then codemd_base_put HEAD; echo "CODEMD_BASE $index unavailable"; return 0; fi
  echo "CODEMD_BASE_OUTPUT $index"
  out="$( cd "$root" && cd "$folder" && PYTHONPYCACHEPREFIX="$(mktemp -d 2>/dev/null)" timeout 300 bash -c "$command" 2>&1 )"; bcode=$?
  printf "%s\n" "$out" | tail -n 80
  codemd_base_put HEAD
  echo "CODEMD_BASE $index $bcode"
}
codemd_services() {
  local test_file="$1" dir name port image options ready pattern n
  [ -n "$test_file" ] && [ -f "$root/$test_file" ] && command -v docker >/dev/null 2>&1 || return 0
  dir="$(dirname "$root/$test_file")"
  local files=("$root/$test_file")
  case "$test_file" in *.go) files+=("$dir"/*_test.go);; esac
  [ -f "$dir/conftest.py" ] && files+=("$dir/conftest.py")
  while IFS=$'\t' read -r name port image options ready pattern; do
    grep -qEi -- "$pattern" "${files[@]}" 2>/dev/null || continue
    (exec 3<>"/dev/tcp/127.0.0.1/$port") 2>/dev/null && continue
    [ "$options" = "-" ] && options=""
    echo "CodeMD: starting $name ($image) on port $port: this test names it and the run had none"
    docker run -d --name "codemd-$name" -p "$port:$port" $options "$image" >/dev/null 2>&1 || continue
    grep -qE "[[:space:]]$name([[:space:]]|$)" /etc/hosts || echo "127.0.0.1 $name" | sudo tee -a /etc/hosts >/dev/null 2>&1
    for n in $(seq 1 90); do docker exec "codemd-$name" $ready >/dev/null 2>&1 && break; sleep 1; done
    echo "CODEMD_SERVICE $name"
  done <<'CODEMD_SERVICES'
redis	6379	redis:7	-	redis-cli ping	\bredis\b
postgres	5432	postgres:16	-e POSTGRES_PASSWORD=postgres -e POSTGRES_USER=postgres -e POSTGRES_DB=test -e POSTGRES_HOST_AUTH_METHOD=trust	pg_isready -U postgres -h 127.0.0.1	postgres(ql)?://|:5432\b|psycopg|jackc/pgx|lib/pq\b|asyncpg|POSTGRES_(HOST|URL|DSN)
mysql	3306	mysql:8	-e MYSQL_ALLOW_EMPTY_PASSWORD=yes -e MYSQL_DATABASE=test	mysqladmin ping -h 127.0.0.1 --silent	mysql://|:3306\b|go-sql-driver/mysql|pymysql|MySQLdb|mysql2|MYSQL_(HOST|URL|DSN)
mongo	27017	mongo:7	-	mongosh --quiet --eval 1	mongodb://|:27017\b|mongo-driver|pymongo|mongoose|motor_asyncio
CODEMD_SERVICES
}
codemd_with_requirements() {
  local folder="$1" command="$2" log line n code=0 seen="|"
  if ! { [ -f "$root/requirements_all.txt" ] || [ -f "$root/requirements_test_all.txt" ]; }; then
    ( cd "$folder" && eval "$command" ) || code=$?
    return "$code"
  fi
  log="$(mktemp)"
  for n in $(seq 1 30); do
    code=0; ( cd "$folder" && eval "$command" ) >"$log" 2>&1 || code=$?
    [ "$code" -eq 0 ] && break
    line="$(cd "$root" && python3 -c 'ALIASES = {'"'"'yaml'"'"': '"'"'pyyaml'"'"', '"'"'pil'"'"': '"'"'pillow'"'"', '"'"'sklearn'"'"': '"'"'scikit-learn'"'"', '"'"'cv2'"'"': '"'"'opencv-python-headless'"'"', '"'"'bs4'"'"': '"'"'beautifulsoup4'"'"', '"'"'dateutil'"'"': '"'"'python-dateutil'"'"', '"'"'jwt'"'"': '"'"'pyjwt'"'"', '"'"'crypto'"'"': '"'"'pycryptodome'"'"', '"'"'serial'"'"': '"'"'pyserial'"'"', '"'"'usb'"'"': '"'"'pyusb'"'"', '"'"'paho'"'"': '"'"'paho-mqtt'"'"', '"'"'openssl'"'"': '"'"'pyopenssl'"'"'}
import glob, re, sys
missing = re.search(r"No module named '"'"'([A-Za-z0-9_]+)", open(sys.argv[1], errors="ignore").read())
if not missing:
    sys.exit()
found = {}
for name in sorted(glob.glob("requirements*.txt") + glob.glob("requirements/*.txt")):
    for line in open(name, errors="ignore"):
        m = re.match(r"\s*([A-Za-z0-9][A-Za-z0-9._-]*)(\[[^\]]*\])?\s*((?:==|>=|~=|<=|<|>|!=)[^#;\s]*)?", line)
        if m:
            found.setdefault(re.sub(r"[._]", "-", m.group(1).lower()), "".join(g or "" for g in m.groups()))
module = missing.group(1).lower().replace("_", "-")
for package in (ALIASES.get(module, module), module, "python-" + module, "py" + module):
    if package in found:
        print(found[package])
        break
' "$log" 2>/dev/null)"
    [ -n "$line" ] || break
    case "$seen" in *"|$line|"*) break;; esac
    seen="$seen$line|"
    python -m pip install -q "$line" >/dev/null 2>&1 || break
    echo "CodeMD: installed $line from this repository's requirements: the tests import it"
  done
  cat "$log"; rm -f "$log"
  return "$code"
}
if [ "$target" = "all" ] || [ "$target" = "0" ]; then
codemd_services apps/linux/tests/test_packaged_runtime_smoke.py
: > "$root/.codemd/test-results/0.started"
code=0; codemd_with_requirements . 'python -m pytest -q apps/linux/tests/test_packaged_runtime_smoke.py' || code=$?
echo "$code" > "$root/.codemd/test-results/0.exit"
echo "CODEMD_RESULT 0 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'python -m pytest -q apps/linux/tests/test_packaged_runtime_smoke.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 0 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 0 . 'python -m pytest -q apps/linux/tests/test_packaged_runtime_smoke.py'; fi
fi
exit "$status"
