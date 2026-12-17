---
description: İstenen geliştirmeyi planlar, ayrı dalda yapar, test eder, güvenlik + tasarım açısından gözden geçirir
argument-hint: "<ne yapılsın>"
---
İstek: "$ARGUMENTS"
Projede `docs/PROGRESS.md` yoksa önce kullanıcıya "Bu proje henüz tanıtılmamış; önce `/proje-kur` çalıştırayım mı?" diye sor (komut yine de çalışabilir).

1. Anla: ilgili dosyaları hedefli bul. `docs/DECISIONS.md` içinde bu konuda karar veya reddedilmiş yaklaşım var mı bak. Belirsizlik varsa tek, net soru sor.
2. Plan: kısa plan (değişecek dosyalar, şema/migration gerekir mi, test planı). Küçük iş → devam. Şema, ödeme/kimlik/izin, 5+ dosya veya tasarım yönü değişikliği → planı göster, onay bekle (büyük işte `writing-plans`).
3. Dal: ana/yayın dalındaysan yeni dal aç (`ozellik/<kisa-ad>`). Kullanıcının commit edilmemiş değişikliklerini koru.
4. Uygula: sadece istenen kapsam, gereksiz refactor yok. Kural değişiyorsa önce test (`test-driven-development`). Şema değişikliği = yeni migration. Arayüz metinleri projenin dilinde, tasarım sistemine uygun. Hata ayıklarken `systematic-debugging`.
5. Doğrula: projenin typecheck + test + build komutları; arayüz değiştiyse qa-performance ile ilgili sayfanın tarayıcı kontrolü.
6. Gözden geçir (sadece ilgili uzmanlar, paralel): güvenlik yüzeyine dokunduysa security-reviewer + `differential-review`; arayüz değiştiyse design-reviewer. KRİTİK/YÜKSEK bulguları düzelt, 5'i tekrarla.
7. Commit (gizli bilgi kancası otomatik çalışır). Push/merge öncesi CI'ın neyi tetiklediğini kontrol et (yayın, APK, site) ve kullanıcıya sor.
8. Rapor (kısa, Türkçe): ne yapıldı, değişen dosyalar, test sonuçları, kalan riskler, kullanıcının yapacakları. `verification-before-completion`: kanıtsız "bitti" deme. Önemli karar → `docs/DECISIONS.md`.
