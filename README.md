# claude-ekip

Claude Code için **her projede çalışan** ortak uzman ekibi: 5 uzman agent, 10 komut, 15 skill, gizli bilgi koruması ve güvenlik tarayıcıları.
Proje bilgisi burada **yoktur**; her projenin hafızası kendi reposunda durur (`/proje-kur` oluşturur).

## Kurulum
```bash
git clone https://github.com/<kullanıcı>/claude-ekip ~/claude-ekip && bash ~/claude-ekip/install.sh
```
- Her şeyi `~/.claude/` içine kurar → o makinedeki **bütün** projelerde geçerli.
- Tekrar çalıştırmak güvenli (günceller). Mevcut `settings.json` ve `CLAUDE.md` silinmez, birleştirilir; yedeği `~/.claude/*.yedek-*`.
- Gerekenler: bash, git, jq. Tarayıcılar (gitleaks, osv-scanner, semgrep) ilk taramada `~/.claude/tools/kur.sh` ile sürümü sabit ve SHA-256 doğrulamalı kurulur.
- Bulut (claude.ai/code): ortamın kurulum betiğine yukarıdaki satırı eklemek yeterli; her yeni sohbet ekiple açılır.

## Komutlar
| Komut | Ne yapar |
|---|---|
| `/proje-kur` | Yeni projeyi tanır, hafıza dosyalarını oluşturur (tek sefer) |
| `/devam` | Kaldığı yerden devam eder |
| `/gelistir <iş>` | Planlar, yapar, test eder, inceletir |
| `/denetim` | Tam denetim (tasarım, güvenlik, kod, test, performans) |
| `/tasarim [hedef]` | Tasarım/UX + yapay zekâ klişesi puanı + her sorun için düzeltme prompt'u (impeccable) |
| `/guvenlik` | Derin güvenlik incelemesi + tarayıcılar |
| `/kod` | Mimari ve kod kalitesi |
| `/test` | Testleri ve tarayıcı testini çalıştırır |
| `/devir` | Sohbeti bitirirken durumu kaydeder |
| `/hafiza` | Hafıza dosyalarını düzenler |

## Uzmanlar (sadece okur, rapor verir)
design-reviewer · security-reviewer · code-architect · qa-performance · release-guard

## Güvenlik
- `.env`, imza anahtarı, `google-services.json` okunamaz; force-push, `reset --hard`, dal silme, canlı veritabanı/deploy komutları yasak; merge ve canlı servis komutları onay ister.
- Her `git commit` öncesi gitleaks çalışır; gizli bilgi varsa commit durur (`~/.claude/hooks/gizli-koruma.sh`). Kasıtlı istisnalar projenin `.gitleaksignore` dosyasına.
- Proje kendi `.claude/settings.json` ve agent'larıyla bunları genişletebilir; aynı adlı proje agent'ı bu ekibin önüne geçer.

## Lisans
Bu repodaki kendi dosyalar MIT. Skill'ler kendi lisanslarıyla, sabit commit'ten kopyalandı: `skills/THIRD_PARTY.md`.
