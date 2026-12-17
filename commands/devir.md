---
description: Oturumun durumunu kaydeder; yeni sohbet kaldığı yerden devam edebilsin
argument-hint: "[isteğe bağlı not]"
---
Not: "$ARGUMENTS". Dosyalar yoksa önce `/proje-kur`'daki şablonla oluştur.
1. Topla: `git status`, aktif dal, bu oturumdaki commit'ler, değişen dosyalar, çalıştırılan testler ve sonuçları, alınan kararlar, vazgeçilen yaklaşımlar, çözülen/çözülmeyen hatalar.
2. `docs/PROGRESS.md`: en üstteki "Sonraki oturum" bloğunu baştan yaz (tarih, dal, son durum, yarım kalan iş tam yeriyle, sıradaki somut adım, dikkat edilecekler; eski bloğu kısaltıp altta bırak). Durum tablosunu güncelle (bitti = testle/kodla doğrulandı, değilse "doğrulanmadı"). Hataları "Bilinen sorunlar" / "Çözülenler"e işle.
3. `docs/DECISIONS.md`: yeni kararlar tarihli (neden + alternatifler). Eski kararı silme, "yerini aldı → <tarih>" diye işaretle. Vazgeçilenler → "Reddedilenler".
4. Gizli bilgi (anahtar, şifre, token, kişisel telefon/e-posta) yazma.
5. Kısa tut (PROGRESS.md ~150 satırı geçerse eski kısımları özetle).
6. Commit et (`docs: oturum devri <tarih>`); push için CI etkisini kontrol edip onay iste.
7. Kullanıcıya 5 satır özet + "Yeni sohbette `/devam` yaz."
