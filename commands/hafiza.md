---
description: Projenin hafıza dosyalarını düzenler (tekrarları birleştirir, eskiyenleri işaretler, kısaltır)
argument-hint: "[isteğe bağlı odak]"
---
Odak: "$ARGUMENTS". Dosyalar: CLAUDE.md, docs/PROGRESS.md, docs/DECISIONS.md, docs/DESIGN.md.
1. Bilgiyi doğru yere taşı: kurallar → CLAUDE.md; durum/hatalar → PROGRESS.md; kararlar → DECISIONS.md; tasarım → DESIGN.md. Tekrarları birleştir.
2. Kodla çelişen bilgiyi bul ve düzelt; emin değilsen "doğrulanmadı" diye işaretle.
3. Karar geçmişini silme ("yerini aldı → <tarih>"); kullanıcı düzeltmelerini ve reddedilenleri koru.
4. Hedef: CLAUDE.md < 150 satır, PROGRESS.md < 150 satır. Gizli bilgi bulursan kaldır ve söyle.
5. Değişiklik özetini göster, onayla commit et.
