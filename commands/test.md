---
description: Projenin testlerini çalıştırır (typecheck, test, build; istenirse tarayıcı ve hız ölçümü)
argument-hint: "[isteğe bağlı: 'tarayıcı', 'hız', belirli akış]"
---
Kapsam: "$ARGUMENTS".
1. Her zaman: projenin kendi komutlarını bul (package.json scripts, Makefile, README) → bağımlılık kurulumu (gerekirse) → typecheck/lint → test → build. Komut yoksa söyle.
2. Arayüz değiştiyse veya argümanda tarayıcı/akış/ekran varsa: qa-performance ile tarayıcı testi.
3. "hız"/"performans" varsa: qa-performance ile paket boyutu + Lighthouse.
Rapor (kısa): komut başına geçti/kaldı; kalan testin çıktısı aynen; bulunan hatalar; ölçümler. Kodu düzeltme; öner, kullanıcı isterse `/gelistir`.
