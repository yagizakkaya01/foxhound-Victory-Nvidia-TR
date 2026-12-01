# Betikler

PowerShell betiklerini indirip klasörde sağ tıklayarak "Terminalde aç" deyin, sonra:

| Betik | Ne yapar | Komut |
|---|---|---|
| `sistem-bilgisi.ps1` | İşlemci, RAM, sayfa dosyası, ekran kartı, GPU zamanlaması, diskleri listeler | `powershell -ExecutionPolicy Bypass -File .\sistem-bilgisi.ps1` |
| `sayfa-dosyasi.ps1` | Sayfa dosyasını seçilen sürücüde 24–32 GB'a sabitler. **Yönetici** PowerShell gerekir, sonrasında yeniden başlatın. | `powershell -ExecutionPolicy Bypass -File .\sayfa-dosyasi.ps1 -Surucu C` |
| `log-ozet.ps1` | En yeni Foxhound logunun özetini çıkarır: FPS, ekran kartı doluluğu, bellek uyarıları | `powershell -ExecutionPolicy Bypass -File .\log-ozet.ps1` |

`-Surucu` değerini, SSD'nizin harfiyle değiştirin (`sistem-bilgisi.ps1` sürücüleri listeler).

Betikler internete bağlanmaz ve hiçbir şey göndermez. Ne yaptıklarını görmek için çalıştırmadan önce bir metin düzenleyicide açabilirsiniz.
