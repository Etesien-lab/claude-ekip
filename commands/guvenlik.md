---
description: Derin güvenlik incelemesi (yetki, veri erişimi, sızıntı, bağımlılıklar, sunucu fonksiyonları, CI)
argument-hint: "[isteğe bağlı odak: örn. 'ödeme', 'giriş', 'son değişiklikler']"
---
`/denetim guvenlik $ARGUMENTS` akışını uygula; sadece security-reviewer.
Önce `bash ~/.claude/tools/tara.sh` çalıştır ve özetini uzmana ver. Odak "son değişiklikler" veya bir dal/commit ise uzmana `differential-review` kullanmasını söyle.
Kod değiştirme. Düzeltmeyi kullanıcı isterse `/gelistir` ile yap.
