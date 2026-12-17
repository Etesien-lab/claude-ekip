#!/usr/bin/env bash
# Projede güvenlik taraması: gizli bilgi (gitleaks), bağımlılık açıkları (osv-scanner, olmazsa npm audit),
# kod kalıpları (semgrep). Sadece okur. Bulunduğun git projesinin kökünü tarar.
# Çıktılar: ${TARA_CIKTI:-/tmp/tara-<proje>}/   Ek hariç tutma: TARA_HARIC="klasor1 klasor2"
set -uo pipefail
ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"; cd "$ROOT"
OUT="${TARA_CIKTI:-/tmp/tara-$(basename "$ROOT")}"; mkdir -p "$OUT"
export SEMGREP_ENABLE_VERSION_CHECK=0 SEMGREP_SEND_METRICS=off
export PATH="$HOME/.local/bin:$PATH"
command -v gitleaks >/dev/null && command -v semgrep >/dev/null || bash "$HOME/.claude/tools/kur.sh" || { echo "Araçlar kurulamadı."; exit 1; }
RULES="$HOME/.cache/claude-ekip-semgrep-rules"
echo "== Gizli bilgi (gitleaks): çalışma dosyaları + git geçmişi"
gitleaks dir . --no-banner --redact -r "$OUT/gitleaks-dir.json" >/dev/null 2>&1; echo "dosyalar: $(jq length "$OUT/gitleaks-dir.json" 2>/dev/null || echo '?') bulgu"
if git rev-parse --git-dir >/dev/null 2>&1; then
  gitleaks git . --no-banner --redact -r "$OUT/gitleaks-git.json" >/dev/null 2>&1; echo "git geçmişi: $(jq length "$OUT/gitleaks-git.json" 2>/dev/null || echo '?') bulgu"
fi
echo "== Bağımlılık açıkları"
LOCKS=(); for f in package-lock.json pnpm-lock.yaml yarn.lock requirements.txt poetry.lock go.sum Cargo.lock composer.lock Gemfile.lock; do [ -f "$f" ] && LOCKS+=(--lockfile "$f"); done
if [ ${#LOCKS[@]} -eq 0 ]; then echo "kilit dosyası yok, atlandı"
elif osv-scanner scan source "${LOCKS[@]}" --format json > "$OUT/osv.json" 2>"$OUT/osv.err" || [ -s "$OUT/osv.json" ]; then
  if grep -qi "forbidden\|no rule" "$OUT/osv.err"; then echo "osv-scanner: api.osv.dev erişilemedi"; [ -f package-lock.json ] && npm audit --package-lock-only 2>&1 | tail -3
  else echo "osv-scanner: $(jq '[.results[]?.packages[]?.vulnerabilities[]?] | length' "$OUT/osv.json" 2>/dev/null || echo '?') açık"; fi
fi
echo "== Kod taraması (semgrep)"
CFG=(--config "$RULES/generic/secrets")
FILES="$( (git ls-files 2>/dev/null || find . -type f -not -path './node_modules/*') | grep -v '^node_modules/' )"
has(){ printf '%s\n' "$FILES" | grep -Eq "$1"; }
has '\.(js|jsx|mjs|cjs)$' && CFG+=(--config "$RULES/javascript")
has '\.(ts|tsx)$'         && CFG+=(--config "$RULES/typescript")
has '\.py$'               && CFG+=(--config "$RULES/python")
has '\.go$'               && CFG+=(--config "$RULES/go")
has '\.(java|kt)$'        && CFG+=(--config "$RULES/java")
has '\.php$'              && CFG+=(--config "$RULES/php")
has '\.rb$'               && CFG+=(--config "$RULES/ruby")
has '\.html?$'            && CFG+=(--config "$RULES/html")
EX=(--exclude node_modules --exclude dist --exclude build --exclude .next --exclude .claude --exclude vendor --exclude coverage)
for x in ${TARA_HARIC:-}; do EX+=(--exclude "$x"); done
semgrep scan --metrics=off --quiet "${CFG[@]}" "${EX[@]}" \
  --exclude-rule javascript.lang.correctness.useless-ternary --exclude-rule javascript.browser.security.javascript-confirm.javascript-confirm \
  --severity WARNING --severity ERROR --json -o "$OUT/semgrep.json" . >/dev/null 2>&1
jq -r '.results[] | "\(.extra.severity) \(.path):\(.start.line) \(.check_id | split(".") | last)"' "$OUT/semgrep.json" 2>/dev/null | sort | uniq -c | sort -rn | head -40
echo "Tam çıktılar: $OUT"
