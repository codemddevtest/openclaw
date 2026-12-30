#!/usr/bin/env bash
root="$(pwd)"
target="${1:-all}"
status=0
mkdir -p "$root/codemd-reports" "$root/.codemd/test-results"
if [ "$target" = "finalize" ]; then
  if [ ! -f "$root/.codemd/test-results/0.exit" ]; then if [ -f "$root/.codemd/test-results/0.started" ]; then echo "CODEMD_TIMEOUT 0"; else echo "CODEMD_NOT_REACHED 0"; fi; echo "CODEMD_RESULT 0 124"; else code="$(cat "$root/.codemd/test-results/0.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/1.exit" ]; then if [ -f "$root/.codemd/test-results/1.started" ]; then echo "CODEMD_TIMEOUT 1"; else echo "CODEMD_NOT_REACHED 1"; fi; echo "CODEMD_RESULT 1 124"; else code="$(cat "$root/.codemd/test-results/1.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/2.exit" ]; then if [ -f "$root/.codemd/test-results/2.started" ]; then echo "CODEMD_TIMEOUT 2"; else echo "CODEMD_NOT_REACHED 2"; fi; echo "CODEMD_RESULT 2 124"; else code="$(cat "$root/.codemd/test-results/2.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/3.exit" ]; then if [ -f "$root/.codemd/test-results/3.started" ]; then echo "CODEMD_TIMEOUT 3"; else echo "CODEMD_NOT_REACHED 3"; fi; echo "CODEMD_RESULT 3 124"; else code="$(cat "$root/.codemd/test-results/3.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/4.exit" ]; then if [ -f "$root/.codemd/test-results/4.started" ]; then echo "CODEMD_TIMEOUT 4"; else echo "CODEMD_NOT_REACHED 4"; fi; echo "CODEMD_RESULT 4 124"; else code="$(cat "$root/.codemd/test-results/4.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/5.exit" ]; then if [ -f "$root/.codemd/test-results/5.started" ]; then echo "CODEMD_TIMEOUT 5"; else echo "CODEMD_NOT_REACHED 5"; fi; echo "CODEMD_RESULT 5 124"; else code="$(cat "$root/.codemd/test-results/5.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/6.exit" ]; then if [ -f "$root/.codemd/test-results/6.started" ]; then echo "CODEMD_TIMEOUT 6"; else echo "CODEMD_NOT_REACHED 6"; fi; echo "CODEMD_RESULT 6 124"; else code="$(cat "$root/.codemd/test-results/6.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/7.exit" ]; then if [ -f "$root/.codemd/test-results/7.started" ]; then echo "CODEMD_TIMEOUT 7"; else echo "CODEMD_NOT_REACHED 7"; fi; echo "CODEMD_RESULT 7 124"; else code="$(cat "$root/.codemd/test-results/7.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/8.exit" ]; then if [ -f "$root/.codemd/test-results/8.started" ]; then echo "CODEMD_TIMEOUT 8"; else echo "CODEMD_NOT_REACHED 8"; fi; echo "CODEMD_RESULT 8 124"; else code="$(cat "$root/.codemd/test-results/8.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/9.exit" ]; then if [ -f "$root/.codemd/test-results/9.started" ]; then echo "CODEMD_TIMEOUT 9"; else echo "CODEMD_NOT_REACHED 9"; fi; echo "CODEMD_RESULT 9 124"; else code="$(cat "$root/.codemd/test-results/9.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/10.exit" ]; then if [ -f "$root/.codemd/test-results/10.started" ]; then echo "CODEMD_TIMEOUT 10"; else echo "CODEMD_NOT_REACHED 10"; fi; echo "CODEMD_RESULT 10 124"; else code="$(cat "$root/.codemd/test-results/10.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/11.exit" ]; then if [ -f "$root/.codemd/test-results/11.started" ]; then echo "CODEMD_TIMEOUT 11"; else echo "CODEMD_NOT_REACHED 11"; fi; echo "CODEMD_RESULT 11 124"; else code="$(cat "$root/.codemd/test-results/11.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/12.exit" ]; then if [ -f "$root/.codemd/test-results/12.started" ]; then echo "CODEMD_TIMEOUT 12"; else echo "CODEMD_NOT_REACHED 12"; fi; echo "CODEMD_RESULT 12 124"; else code="$(cat "$root/.codemd/test-results/12.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/13.exit" ]; then if [ -f "$root/.codemd/test-results/13.started" ]; then echo "CODEMD_TIMEOUT 13"; else echo "CODEMD_NOT_REACHED 13"; fi; echo "CODEMD_RESULT 13 124"; else code="$(cat "$root/.codemd/test-results/13.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/14.exit" ]; then if [ -f "$root/.codemd/test-results/14.started" ]; then echo "CODEMD_TIMEOUT 14"; else echo "CODEMD_NOT_REACHED 14"; fi; echo "CODEMD_RESULT 14 124"; else code="$(cat "$root/.codemd/test-results/14.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/15.exit" ]; then if [ -f "$root/.codemd/test-results/15.started" ]; then echo "CODEMD_TIMEOUT 15"; else echo "CODEMD_NOT_REACHED 15"; fi; echo "CODEMD_RESULT 15 124"; else code="$(cat "$root/.codemd/test-results/15.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/16.exit" ]; then if [ -f "$root/.codemd/test-results/16.started" ]; then echo "CODEMD_TIMEOUT 16"; else echo "CODEMD_NOT_REACHED 16"; fi; echo "CODEMD_RESULT 16 124"; else code="$(cat "$root/.codemd/test-results/16.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/17.exit" ]; then if [ -f "$root/.codemd/test-results/17.started" ]; then echo "CODEMD_TIMEOUT 17"; else echo "CODEMD_NOT_REACHED 17"; fi; echo "CODEMD_RESULT 17 124"; else code="$(cat "$root/.codemd/test-results/17.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/18.exit" ]; then if [ -f "$root/.codemd/test-results/18.started" ]; then echo "CODEMD_TIMEOUT 18"; else echo "CODEMD_NOT_REACHED 18"; fi; echo "CODEMD_RESULT 18 124"; else code="$(cat "$root/.codemd/test-results/18.exit")"; fi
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
if [ "$target" = "all" ] || [ "$target" = "0" ]; then
codemd_services extensions/acpx/src/harness-attempt.agent-end.test.ts
: > "$root/.codemd/test-results/0.started"
code=0; ( cd . && eval 'npx vitest run "extensions/acpx/src/harness-attempt.agent-end.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/0.exit"
echo "CODEMD_RESULT 0 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "extensions/acpx/src/harness-attempt.agent-end.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 0 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 0 . 'npx vitest run "extensions/acpx/src/harness-attempt.agent-end.test.ts"'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "1" ]; then
codemd_services extensions/browser/chrome-extension/background.input-receipt.test.ts
: > "$root/.codemd/test-results/1.started"
code=0; ( cd . && eval 'npx vitest run "extensions/browser/chrome-extension/background.input-receipt.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/1.exit"
echo "CODEMD_RESULT 1 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "extensions/browser/chrome-extension/background.input-receipt.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 1 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 1 . 'npx vitest run "extensions/browser/chrome-extension/background.input-receipt.test.ts"'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "2" ]; then
codemd_services extensions/browser/chrome-extension/modules/extension-origin-barrier.test.ts
: > "$root/.codemd/test-results/2.started"
code=0; ( cd . && eval 'npx vitest run "extensions/browser/chrome-extension/modules/extension-origin-barrier.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/2.exit"
echo "CODEMD_RESULT 2 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "extensions/browser/chrome-extension/modules/extension-origin-barrier.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 2 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 2 . 'npx vitest run "extensions/browser/chrome-extension/modules/extension-origin-barrier.test.ts"'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "3" ]; then
codemd_services extensions/browser/chrome-extension/modules/relay-command-handler.test.ts
: > "$root/.codemd/test-results/3.started"
code=0; ( cd . && eval 'npx vitest run "extensions/browser/chrome-extension/modules/relay-command-handler.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/3.exit"
echo "CODEMD_RESULT 3 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "extensions/browser/chrome-extension/modules/relay-command-handler.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 3 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 3 . 'npx vitest run "extensions/browser/chrome-extension/modules/relay-command-handler.test.ts"'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "4" ]; then
codemd_services extensions/browser/chrome-extension/modules/tab-access.test.ts
: > "$root/.codemd/test-results/4.started"
code=0; ( cd . && eval 'npx vitest run "extensions/browser/chrome-extension/modules/tab-access.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/4.exit"
echo "CODEMD_RESULT 4 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "extensions/browser/chrome-extension/modules/tab-access.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 4 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 4 . 'npx vitest run "extensions/browser/chrome-extension/modules/tab-access.test.ts"'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "5" ]; then
codemd_services extensions/browser/src/browser/extension-relay/relay-bootstrap.integration.test.ts
: > "$root/.codemd/test-results/5.started"
code=0; ( cd . && eval 'npx vitest run "extensions/browser/src/browser/extension-relay/relay-bootstrap.integration.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/5.exit"
echo "CODEMD_RESULT 5 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "extensions/browser/src/browser/extension-relay/relay-bootstrap.integration.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 5 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 5 . 'npx vitest run "extensions/browser/src/browser/extension-relay/relay-bootstrap.integration.test.ts"'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "6" ]; then
codemd_services extensions/codex/src/app-server/attempt-steering.test.ts
: > "$root/.codemd/test-results/6.started"
code=0; ( cd . && eval 'npx vitest run "extensions/codex/src/app-server/attempt-steering.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/6.exit"
echo "CODEMD_RESULT 6 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "extensions/codex/src/app-server/attempt-steering.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 6 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 6 . 'npx vitest run "extensions/codex/src/app-server/attempt-steering.test.ts"'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "7" ]; then
codemd_services extensions/codex/src/app-server/run-attempt.durable-context.test.ts
: > "$root/.codemd/test-results/7.started"
code=0; ( cd . && eval 'npx vitest run "extensions/codex/src/app-server/run-attempt.durable-context.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/7.exit"
echo "CODEMD_RESULT 7 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "extensions/codex/src/app-server/run-attempt.durable-context.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 7 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 7 . 'npx vitest run "extensions/codex/src/app-server/run-attempt.durable-context.test.ts"'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "8" ]; then
codemd_services extensions/codex/src/app-server/run-attempt.history-seed.test.ts
: > "$root/.codemd/test-results/8.started"
code=0; ( cd . && eval 'npx vitest run "extensions/codex/src/app-server/run-attempt.history-seed.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/8.exit"
echo "CODEMD_RESULT 8 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "extensions/codex/src/app-server/run-attempt.history-seed.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 8 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 8 . 'npx vitest run "extensions/codex/src/app-server/run-attempt.history-seed.test.ts"'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "9" ]; then
codemd_services extensions/codex/src/app-server/run-attempt.plugin-steering.test.ts
: > "$root/.codemd/test-results/9.started"
code=0; ( cd . && eval 'npx vitest run "extensions/codex/src/app-server/run-attempt.plugin-steering.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/9.exit"
echo "CODEMD_RESULT 9 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "extensions/codex/src/app-server/run-attempt.plugin-steering.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 9 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 9 . 'npx vitest run "extensions/codex/src/app-server/run-attempt.plugin-steering.test.ts"'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "10" ]; then
codemd_services extensions/codex/src/app-server/sandbox-exec-server.fs-bridge-composition.test.ts
: > "$root/.codemd/test-results/10.started"
code=0; ( cd . && eval 'npx vitest run "extensions/codex/src/app-server/sandbox-exec-server.fs-bridge-composition.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/10.exit"
echo "CODEMD_RESULT 10 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "extensions/codex/src/app-server/sandbox-exec-server.fs-bridge-composition.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 10 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 10 . 'npx vitest run "extensions/codex/src/app-server/sandbox-exec-server.fs-bridge-composition.test.ts"'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "11" ]; then
codemd_services extensions/discord/src/config-schema.test.ts
: > "$root/.codemd/test-results/11.started"
code=0; ( cd . && eval 'npx vitest run "extensions/discord/src/config-schema.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/11.exit"
echo "CODEMD_RESULT 11 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "extensions/discord/src/config-schema.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 11 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 11 . 'npx vitest run "extensions/discord/src/config-schema.test.ts"'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "12" ]; then
codemd_services extensions/irc/src/monitor.test.ts
: > "$root/.codemd/test-results/12.started"
code=0; ( cd . && eval 'npx vitest run "extensions/irc/src/monitor.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/12.exit"
echo "CODEMD_RESULT 12 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "extensions/irc/src/monitor.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 12 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 12 . 'npx vitest run "extensions/irc/src/monitor.test.ts"'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "13" ]; then
codemd_services extensions/memory-core/src/memory/manager-reindex-resume.test.ts
: > "$root/.codemd/test-results/13.started"
code=0; ( cd . && eval 'npx vitest run "extensions/memory-core/src/memory/manager-reindex-resume.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/13.exit"
echo "CODEMD_RESULT 13 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "extensions/memory-core/src/memory/manager-reindex-resume.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 13 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 13 . 'npx vitest run "extensions/memory-core/src/memory/manager-reindex-resume.test.ts"'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "14" ]; then
codemd_services extensions/memory-wiki/src/cli.shared-refusal.test.ts
: > "$root/.codemd/test-results/14.started"
code=0; ( cd . && eval 'npx vitest run "extensions/memory-wiki/src/cli.shared-refusal.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/14.exit"
echo "CODEMD_RESULT 14 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "extensions/memory-wiki/src/cli.shared-refusal.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 14 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 14 . 'npx vitest run "extensions/memory-wiki/src/cli.shared-refusal.test.ts"'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "15" ]; then
codemd_services extensions/minimax/src/minimax-web-search-provider.test.ts
: > "$root/.codemd/test-results/15.started"
code=0; ( cd . && eval 'npx vitest run "extensions/minimax/src/minimax-web-search-provider.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/15.exit"
echo "CODEMD_RESULT 15 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "extensions/minimax/src/minimax-web-search-provider.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 15 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 15 . 'npx vitest run "extensions/minimax/src/minimax-web-search-provider.test.ts"'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "16" ]; then
codemd_services extensions/telegram/src/bot-message-dispatch.preview.telegram-http.test.ts
: > "$root/.codemd/test-results/16.started"
code=0; ( cd . && eval 'npx vitest run "extensions/telegram/src/bot-message-dispatch.preview.telegram-http.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/16.exit"
echo "CODEMD_RESULT 16 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "extensions/telegram/src/bot-message-dispatch.preview.telegram-http.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 16 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 16 . 'npx vitest run "extensions/telegram/src/bot-message-dispatch.preview.telegram-http.test.ts"'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "17" ]; then
codemd_services packages/ai/src/providers/openai-responses-terminal-usage.test.ts
: > "$root/.codemd/test-results/17.started"
code=0; ( cd . && eval 'npx vitest run "packages/ai/src/providers/openai-responses-terminal-usage.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/17.exit"
echo "CODEMD_RESULT 17 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "packages/ai/src/providers/openai-responses-terminal-usage.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 17 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 17 . 'npx vitest run "packages/ai/src/providers/openai-responses-terminal-usage.test.ts"'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "18" ]; then
codemd_services src/agents/agent-command.compaction-rotation.test.ts
: > "$root/.codemd/test-results/18.started"
code=0; ( cd . && eval 'npx vitest run "src/agents/agent-command.compaction-rotation.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/18.exit"
echo "CODEMD_RESULT 18 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "src/agents/agent-command.compaction-rotation.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 18 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 18 . 'npx vitest run "src/agents/agent-command.compaction-rotation.test.ts"'; fi
fi
exit "$status"
