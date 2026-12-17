#!/usr/bin/env bash
# Güvenlik tarama araçlarını kurar (Linux x64: bulut oturumu veya WSL). Gerektiğinde tara.sh kendisi çağırır.
# Sürümler sabittir; indirilen dosyalar resmi SHA-256 listesiyle doğrulanır.
# Proje dosyalarına dokunmaz. Kurulum yeri: ~/.local/bin ve ~/.cache/claude-ekip-semgrep-rules
set -euo pipefail
export SEMGREP_ENABLE_VERSION_CHECK=0 SEMGREP_SEND_METRICS=off
GITLEAKS_VERSION=8.30.1
OSV_VERSION=2.8.0
SEMGREP_VERSION=1.189.0
SEMGREP_RULES_REF=bcee624   # semgrep/semgrep-rules commit (registry semgrep.dev her ağda açık olmayabilir)
BIN="$HOME/.local/bin"; mkdir -p "$BIN"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
cd "$TMP"
if ! "$BIN/gitleaks" version 2>/dev/null | grep -q "$GITLEAKS_VERSION"; then
  u="https://github.com/gitleaks/gitleaks/releases/download/v$GITLEAKS_VERSION"
  curl -fsSL -o gl.tgz "$u/gitleaks_${GITLEAKS_VERSION}_linux_x64.tar.gz"
  curl -fsSL -o gl.txt "$u/gitleaks_${GITLEAKS_VERSION}_checksums.txt"
  grep 'linux_x64.tar.gz' gl.txt | awk '{print $1"  gl.tgz"}' | sha256sum -c -
  tar xzf gl.tgz gitleaks && install -m 755 gitleaks "$BIN/gitleaks"
fi
if ! "$BIN/osv-scanner" --version 2>/dev/null | grep -q "$OSV_VERSION"; then
  u="https://github.com/google/osv-scanner/releases/download/v$OSV_VERSION"
  curl -fsSL -o osv-scanner "$u/osv-scanner_linux_amd64"
  curl -fsSL -o osv.txt "$u/osv-scanner_SHA256SUMS"
  grep 'osv-scanner_linux_amd64$' osv.txt | awk '{print $1"  osv-scanner"}' | sha256sum -c -
  install -m 755 osv-scanner "$BIN/osv-scanner"
fi
if ! semgrep --version 2>/dev/null | grep -q "$SEMGREP_VERSION"; then
  python3 -m pip install -q --user "semgrep==$SEMGREP_VERSION" 2>/dev/null || python3 -m pip install -q "semgrep==$SEMGREP_VERSION"
fi
RULES="$HOME/.cache/claude-ekip-semgrep-rules"
if [ ! -d "$RULES/.git" ]; then
  git clone -q --filter=blob:none https://github.com/semgrep/semgrep-rules "$RULES"
fi
git -C "$RULES" checkout -q "$SEMGREP_RULES_REF" 2>/dev/null || { git -C "$RULES" fetch -q origin && git -C "$RULES" checkout -q "$SEMGREP_RULES_REF"; }
echo "Hazır: gitleaks $("$BIN/gitleaks" version), osv-scanner $OSV_VERSION, semgrep $(semgrep --version 2>/dev/null || echo '?'), kurallar $SEMGREP_RULES_REF"
