#!/usr/bin/env bash
# Claude bir "git commit" çalıştırmadan önce, commit'e girebilecek dosyalarda
# şifre / API anahtarı / özel anahtar var mı diye gitleaks ile bakar.
# Sızıntı varsa commit'i durdurur (çıkış kodu 2) ve Claude'a nedenini söyler.
# Sadece okur; proje dosyalarını değiştirmez.
input="$(cat)"
cmd="$(printf '%s' "$input" | jq -r '.tool_input.command // ""' 2>/dev/null || true)"
# 1) Gizli dosyaları terminalden okuma/kopyalama engeli (Read aracındaki yasağın Bash'teki karşılığı).
#    .env.example ve .env.android kasıtlı olarak açıktır (sadece örnek / publishable anahtar).
if printf '%s' "$cmd" | grep -Eq '(^|[[:space:]"'"'"'/=<>])\.env(\.(local|production|prod|development|dev|test|staging|[A-Za-z0-9_-]+\.local))?($|[[:space:]"'"'"';|&)>])|\.(jks|keystore|p12|pem)($|[[:space:]"'"'"';|&)])|google-services\.json|service[-_]account[^[:space:]]*\.json'; then
  echo "ENGELLENDİ: Bu komut gizli bilgi içerebilecek bir dosyaya (.env, imza anahtarı, servis hesabı) dokunuyor. Bu dosyalar okunmaz, yazdırılmaz, kopyalanmaz. Gerekirse kullanıcıdan, değeri sohbete yazmadan kendisinin yapmasını iste." >&2
  exit 2
fi
# 2) Commit öncesi sızıntı taraması
case "$cmd" in
  *"git commit"*|*"git -c "*" commit"*) ;;
  *) exit 0 ;;
esac
GL="$(command -v gitleaks || true)"
[ -z "$GL" ] && [ -x "$HOME/.local/bin/gitleaks" ] && GL="$HOME/.local/bin/gitleaks"
if [ -z "$GL" ]; then
  echo "Uyarı: gitleaks kurulu değil, commit öncesi sızıntı taraması yapılamadı. Kurmak için: bash ~/.claude/tools/kur.sh" >&2
  exit 0
fi
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0
# Kanca komut çalışmadan ÖNCE çalışır: "git add -A && git commit" zincirinde dosyalar henüz
# sahnelenmemiş olabilir. Bu yüzden sahnelenmiş + değişmiş + yeni dosyaların kopyası tek seferde taranır.
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
{ git diff --cached --name-only --diff-filter=ACMR; git ls-files -m -o --exclude-standard; } 2>/dev/null | sort -u |
while IFS= read -r f; do
  [ -f "$f" ] || continue
  mkdir -p "$TMP/src/$(dirname "$f")" && cp "$f" "$TMP/src/$f"
done
[ -d "$TMP/src" ] || exit 0
[ -f .gitleaksignore ] && cp .gitleaksignore "$TMP/src/.gitleaksignore"
out="$(cd "$TMP/src" && "$GL" dir . --redact --no-banner --no-color --exit-code 3 -v 2>&1)"; rc=$?
if [ "$rc" = 3 ]; then
  echo "COMMIT DURDURULDU: commit'e girecek dosyalarda gizli bilgi (şifre/anahtar) bulundu. Değeri yazdırma; dosyayı commit'ten çıkar veya kasıtlıysa .gitleaksignore'a gerekçesiyle ekle." >&2
  printf '%s\n' "$out" | grep -E '^(Finding|RuleID|File|Line):' | head -24 >&2
  exit 2
fi
exit 0
