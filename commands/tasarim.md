---
description: Tasarım, UX ve yapay zekâ klişesi denetimi; her sorun için hazır düzeltme prompt'u yazar
argument-hint: "[sayfa/ekran/bileşen veya site adresi]"
---
Hedef: "$ARGUMENTS" (boşsa ana sayfa / ana ekran).
1. design-reviewer uzmanını çalıştır: `impeccable` (critique + audit) ve `web-design-guidelines` ile. Çalışan bir sayfa yoksa ve görsel gerekiyorsa önce qa-performance'tan ilgili sayfanın ekran görüntülerini iste (mobil/masaüstü, açık/koyu).
2. Rapor (Türkçe):
   - **Klişe puanı** (0-10, 10 = tamamen özgün) ve tek cümle gerekçe. "Yapay zekâ yaptı" diye kesin hüküm verme.
   - Önem sırasıyla bulgular (dosya:satır · sorun · neden önemli · çözüm).
   - Her KRİTİK/YÜKSEK/ORTA bulgu için kopyalanıp verilebilecek **düzeltme prompt'u** (kod bloğu içinde, `/gelistir ...` ile başlayan, net ve tek işe odaklı).
3. Kod değiştirme. Kullanıcı "uygula" derse `/gelistir` akışıyla uygula.
