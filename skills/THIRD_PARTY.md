# Üçüncü taraf skill'ler

Bu klasördeki skill'ler aşağıdaki açık kaynak depolardan **seçilerek kopyalandı** (plugin olarak kurulmadı: hook yok, otomatik güncelleme yok, sürüm sabit).
Güncellemek için: kaynağın yeni sürümünü incele (özellikle `scripts/`), farkı gözden geçir, sonra kopyala ve bu tabloyu güncelle.
Kopyalama tarihi: 2026-12-17.

| Skill klasörü | Kaynak | Commit | Lisans |
|---|---|---|---|
| impeccable | github.com/pbakaus/impeccable (`.claude/skills/impeccable`) | 8b952278b659 | Apache-2.0 (`LICENSE.upstream`) |
| writing-plans, systematic-debugging, verification-before-completion, test-driven-development | github.com/obra/superpowers (`skills/`) | 522986dabe61 | MIT (`LICENSE.upstream`) |
| vercel-react-best-practices, vercel-composition-patterns, web-design-guidelines | github.com/vercel-labs/agent-skills (`skills/`) | 18e8440f8e9e | MIT (README) |
| semgrep, supply-chain-risk-auditor, differential-review, sharp-edges, fp-check | github.com/trailofbits/skills (`plugins/*/skills/`) | c8b882174a4a | CC-BY-SA-4.0 (`LICENSE.upstream`) — atıf: Trail of Bits |
| owasp-security | github.com/mikedamoiseau/owasp-agent-skills | 31e426ebb208 | MIT (`LICENSE.upstream`) |
| webapp-testing | github.com/anthropics/skills (`skills/webapp-testing`) | c82f95bc9d46 | `LICENSE.txt` |

Değişiklikler: Trail of Bits `supply-chain-risk-auditor` içindeki `scripts/test_*.py` test dosyaları çıkarıldı; vercel skill klasörleri `name` alanıyla eşleşsin diye yeniden adlandırıldı. İçerik değiştirilmedi.

Bilerek kurulmayanlar: claude-mem (varsayılan açık analitik, her işlemde hook + ek model maliyeti), gstack (superpowers ile çakışma, kodu ikinci modele gönderme varsayılanı), ui-ux-pro-max / taste-skill (impeccable ile çakışma), token-skill (kuralları CLAUDE.md'de), Consensys repo-security-review (lisans dosyası yok), context7 (bu bulut ağında erişim yok; gerekirse ayrıca eklenir).

## Ağ davranışı notları (2026-12-17 testi)
- `impeccable`: `scripts/impeccable` başlatıcısı, ilk kullanımda motor ikili dosyasını GitHub Releases'tan indirir ve skill içindeki `engine-checksums.txt` ile SHA-256 doğrular (eşleşmezse reddeder). Testte motor ayrıca impeccable.style adresine bağlanmaya çalıştı; bulut ortamında bu adres kapalı ve skill yerel olarak çalışmaya devam etti. Bu adrese izin verilmeyecek.
- `supply-chain-risk-auditor`: sadece paket adlarıyla deps.dev, npm ve GitHub genel API'lerini sorgular (kod göndermez).
- `webapp-testing`: yalnızca yerel sunucuya (localhost) bağlanır.
