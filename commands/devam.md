---
description: Yeni sohbette önceki durumu kurtarır, kodla doğrular, sıradaki adımı söyler
---
1. Oku: proje CLAUDE.md (otomatik yüklenir), `docs/PROGRESS.md` (önce "Sonraki oturum"), sıradaki işle ilgili `docs/DECISIONS.md` maddeleri. Dosyalar yoksa: "Bu proje henüz tanıtılmamış; `/proje-kur` çalıştırayım mı?" de ve dur.
2. Gerçeği kontrol et: `git status`, aktif dal, `git log --oneline -10`; devirde yazan dal/commit var mı; "yarım kalan" dosyalara bak.
3. Doğrula: "bitti" denen son 1-3 iş kodda var mı; hızlıca typecheck + test (komut varsa). Uyuşmazlığı açıkça söyle.
4. Kullanıcıya sade Türkçe, en fazla 10 satır: en son ne yapılıyordu, ne yarım kaldı, test durumu, kritik sorunlar, önerilen sıradaki adım. "Devam edeyim mi?" diye sor; onaysız büyük işe başlama.
