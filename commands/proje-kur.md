---
description: Projeyi ekibe tanıtır (tek seferlik): CLAUDE.md ve hafıza dosyalarını kodu inceleyerek oluşturur
argument-hint: "[isteğe bağlı: proje hakkında kısa açıklama]"
---
Kullanıcının açıklaması: "$ARGUMENTS". Uygulama koduna DOKUNMA; sadece belge dosyaları.
1. İncele (hedefli, tüm dosyaları okuma): README, package.json/pyproject vb., klasör yapısı, CI dosyaları (`.github/workflows` → hangi dal neyi yayınlar), veritabanı/migration klasörü, test komutları, mevcut docs/ ve CLAUDE.md, stil/tasarım dosyaları (CSS değişkenleri, tema, Tailwind config). `git log --oneline -15` ve dallar.
2. Oluştur / güncelle (varsa SİLME, eksikleri ekle):
   - `CLAUDE.md` (< 100 satır): proje ne, yığın, komutlar (dev/test/build), dal ve yayın kuralları (hangi push neyi tetikler), değişmez proje kuralları (koddan/belgeden çıkan), güvenlik sınırları (canlıya dokunma, gizli dosyalar), dil (arayüz Türkçe ise belirt), hafıza dosyalarının yeri.
   - `docs/PROGRESS.md`: en üstte "Sonraki oturum" bloğu; dallar tablosu; durum tablosu (koddan görülen, "doğrulanmadı" işaretli); Bilinen sorunlar; Çözülenler.
   - `docs/DECISIONS.md`: Kararlar tablosu (tarih · karar · neden · durum) + Reddedilenler; koddan/belgelerden çıkan kararlar.
   - `docs/DESIGN.md` (arayüz varsa): marka yönü, renk/yazı/ölçü token'ları (koddan), yasaklar (yapay zekâ klişeleri dahil), kontrol listesi.
   - Kasıtlı olarak repoda duran açık anahtar varsa (ör. istemci/publishable) gerekçesiyle `.gitleaksignore`.
3. Anlamadığın veya koddan çıkaramadığın önemli noktaları (iş modeli, öncelikler) en fazla 5 kısa soru olarak sor; cevapları dosyalara işle.
4. `bash ~/.claude/tools/tara.sh` ile temel güvenlik taraması yap, özetini PROGRESS.md'ye "Temel tarama" olarak yaz.
5. Ayrı dalda (`kurulum/claude-hafiza`) commit et; push/merge için CI etkisini söyleyip onay iste. Kullanıcıya özet + kullanılabilir komutlar (`/devam`, `/gelistir`, `/denetim`, `/tasarim`, `/guvenlik`, `/kod`, `/test`, `/devir`, `/hafiza`).
