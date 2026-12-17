---
description: Projeyi uzman ekiple denetler, tek önceliklendirilmiş rapor verir. Kapsam: all (varsayılan) | guvenlik | tasarim | kod | test
argument-hint: "[all|guvenlik|tasarim|kod|test] [isteğe bağlı odak: dosya/sayfa/ekran]"
---
Denetim. Kapsam ve odak: "$ARGUMENTS" (boşsa: all, tüm proje). Sen orkestratörsün; bu bir denetim, kod DEĞİŞTİRME.
Projede `docs/PROGRESS.md` yoksa önce kullanıcıya "Bu proje henüz tanıtılmamış; önce `/proje-kur` çalıştırayım mı?" diye sor (komut yine de çalışabilir).

1. Hazırlık (kısa): `git status`, aktif dal, son 5 commit; proje CLAUDE.md; `docs/PROGRESS.md` "Bilinen sorunlar" (bilinenleri tekrar raporlama, durumunu güncelle).
2. Kapsama göre uzmanları seç, bağımsız olanları AYNI ANDA (tek mesajda birden çok Agent çağrısı) çalıştır:
   all → security-reviewer, design-reviewer (arayüz varsa), code-architect, qa-performance · guvenlik → security-reviewer · tasarim → design-reviewer · kod → code-architect · test → qa-performance.
   Her uzmana kapsamı, odak dosyalarını ve "en fazla ~40 satır, ortak bulgu formatı" talimatını ver. Gereksiz uzman çağırma.
3. Birleştir: tekrarları tek bulguya indir, çelişen önerileri gerekçeyle çöz, "Şüpheli" bulguları doğrulanmış gibi sunma (önemliyse `fp-check` ile doğrulat).
4. Rapor (Türkçe, sade): 3-5 cümle özet → KRİTİK/YÜKSEK/ORTA/DÜŞÜK/ÖNERİ bulgular (dosya:satır · sorun · neden · çözüm · doğrulama · Doğrulandı/Şüpheli) → temiz bulunanlar → önerilen sıradaki 3 iş.
5. Uzunsa tam raporu `docs/denetim/YYYY-AA-GG-<kapsam>.md`'ye yaz; KRİTİK/YÜKSEK bulguları `docs/PROGRESS.md` "Bilinen sorunlar"a ekle.
