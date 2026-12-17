#!/usr/bin/env bash
# claude-ekip kurulumu: uzmanları, komutları, skill'leri, güvenlik kancasını ve genel kuralları
# kullanıcı düzeyine (~/.claude) kurar; böylece HER projede çalışır.
# Tekrar çalıştırmak güvenlidir (günceller). Mevcut ayarlar silinmez, birleştirilir; yedek alınır.
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)"
DST="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
STAMP="$(date +%Y%m%d-%H%M%S)"
mkdir -p "$DST"/{agents,commands,skills,hooks,tools}
command -v jq >/dev/null || { echo "jq gerekli (apt-get install -y jq)"; exit 1; }

# 1) Dosyalar (ekibin kendi dosyalarını günceller, kullanıcının başka dosyalarına dokunmaz)
cp "$SRC"/agents/*.md   "$DST/agents/"
cp "$SRC"/commands/*.md "$DST/commands/"
for d in "$SRC"/skills/*/; do n="$(basename "$d")"; rm -rf "$DST/skills/$n"; cp -r "$d" "$DST/skills/$n"; done
cp "$SRC/skills/THIRD_PARTY.md" "$DST/skills/THIRD_PARTY.claude-ekip.md"
install -m 755 "$SRC/hooks/gizli-koruma.sh" "$DST/hooks/gizli-koruma.sh"
install -m 755 "$SRC/tools/kur.sh" "$DST/tools/kur.sh"
install -m 755 "$SRC/tools/tara.sh" "$DST/tools/tara.sh"

# 2) Genel CLAUDE.md: işaretli bloğu ekle/güncelle, kullanıcının kendi satırlarını koru
G="$DST/CLAUDE.md"; touch "$G"
if grep -q 'claude-ekip:başla' "$G"; then
  cp "$G" "$G.yedek-$STAMP"
  awk '/claude-ekip:başla/{skip=1} !skip{print} /claude-ekip:bitir/{skip=0}' "$G.yedek-$STAMP" > "$G"
fi
{ [ -s "$G" ] && echo; cat "$SRC/CLAUDE.global.md"; } >> "$G"

# 3) settings.json: izin kuralları ve kancayı birleştir (tekrar eklemez)
S="$DST/settings.json"; [ -s "$S" ] || echo '{}' > "$S"
cp "$S" "$S.yedek-$STAMP"
jq -s '
  .[0] as $cur | .[1] as $add |
  $cur
  | .permissions.deny = ((($cur.permissions.deny // []) + $add.permissions.deny) | unique)
  | .permissions.ask  = ((($cur.permissions.ask  // []) + $add.permissions.ask)  | unique)
  | .hooks.PreToolUse = (
      (($cur.hooks.PreToolUse // []) | map(select((.hooks // []) | map(.command) | any(test("gizli-koruma")) | not)))
      + $add.hooks.PreToolUse )
' "$S.yedek-$STAMP" "$SRC/settings.ekip.json" > "$S"
ls "$DST"/settings.json.yedek-* 2>/dev/null | sort | head -n -3 | xargs -r rm -f || true   # son 3 yedeği tut
ls "$DST"/CLAUDE.md.yedek-* 2>/dev/null | sort | head -n -3 | xargs -r rm -f || true

echo "claude-ekip kuruldu → $DST"
echo "  uzmanlar: $(ls "$SRC"/agents | sed 's/\.md//' | tr '\n' ' ')"
echo "  komutlar: $(ls "$SRC"/commands | sed 's/\.md//;s/^/\//' | tr '\n' ' ')"
echo "  skill'ler: $(ls -d "$SRC"/skills/*/ | wc -l)"
