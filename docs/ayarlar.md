# Ayarlar

Bu sayfadaki öneriler Foxhound v0.8.2 için yazıldı. Yeni sürümlerde seçenekler değişebilir.

## Hangi profil?

| Durum | Profil |
|---|---|
| 8 GB VRAM ya da 32 GB'tan az RAM | **1080p class (Series S)** |
| 12 GB ve üstü VRAM, 32 GB RAM, 1440p monitör | Önce **1440p (Series X)** deneyin, GPU %85'in üstünde doluysa Series S'e geçin |
| 4K | Yalnızca çok güçlü sistemlerde (Series X profili, en ağır seçenek) |

Series X profili, 32 GB'tan az RAM'de ya da 12 GB'tan az VRAM'de belleği taşırır.

## Hazır ayar tabloları

| Ayar | Laptop / 8 GB (ör. RTX 4060–4070 Laptop) | Masaüstü / 16 GB (ör. RTX 4060 Ti 16 GB) |
|---|---|---|
| Resolution | 1080p class (Series S) | 1440p (Series X), yavaşsa 1080p class |
| DLSS | Performance | Performance (GPU'da yer varsa Balanced) |
| Frame Generation | Off | Off (aşağıya bakın) |
| Display | Fullscreen (borderless) | Fullscreen (borderless) |
| VRAM limit | Auto | Auto |
| Texture loading | Auto | Auto |
| Water | With its light | With its light |
| Dark areas | 0.8 | 0.8 |
| Frame rate | **30 fps** | **30 fps** |
| Process priority | Above normal | Above normal |
| Log | Sorun ararken Full, sonra Normal | Sorun ararken Full, sonra Normal |
| Further switches | Boş | Boş |

Masaüstü sütunu bir öneridir, henüz ölçülmedi.

Notlar:
- **Frame rate'i 30'da bırakın.** 40 ve 60 seçenekleri ancak katman bir kareyi 33 ms'den kısa sürede hazırlayabiliyorsa işe yarar. Çoğu sistemde bu mümkün değil.
- **Texture loading → "Detail on demand"** VRAM kullanımını biraz azaltır ama dokuları bulanıklaştırabilir. 8 GB laptopta denediğimizde bir fark görmedik, Auto'da bırakın.
- **DLSS Performance** ekran kartının yükünü azaltır. Darboğaz işlemcideyse FPS'i pek değiştirmez, ama ara sahnelerdeki yavaş anları azaltır.
- **FSR Frame Generation** AMD FidelityFX DLL'lerini gerektirir. NVIDIA kartta DLSS FG'yi kullanın.

## Frame Generation ne zaman açılır?

- Oyun sakin yerlerde zaten **28–30 FPS**'te kalıyorsa açabilirsiniz. Görüntü 60 FPS gibi akar, NVIDIA Reflex de açılır.
- 10–20 FPS'te gecikme hissedilir. Yine de 8 GB laptopta [performans ayarlarıyla](kurulum.md#6-performans-ayarları-8-çekirdek--16-iş-parçacıklı-işlemciler) taban ~15 FPS'e çıkınca FG açıkken oyun belirgin şekilde daha akıcı oldu (ekranda 25–55 FPS). Hızlı aksiyonda gecikme hâlâ fark edilir.
- RTX 40 serisi ve üstü bir kart, ayrıca açık GPU zamanlaması gerekir. FG 0,5–1,4 GB ek VRAM kullanır. 8 GB kartta VRAM sıkışabilir, ama bizim RTX 4070 Laptop 8 GB testimizde (Series S, DLSS Performance) sorun çıkmadı.

## Further switches (ek anahtarlar)

Launcher'daki "further switches" kutusuna `İSİM=değer` biçiminde satırlar yazılır. Adın başında `VICTORY_` yoksa launcher kendisi ekler. **Ne işe yaradığını bilmediğiniz bir şey yazmayın, kutuyu boş bırakın.** Gereken ayarları launcher zaten kendisi yapıyor.

8 GB'lık bir laptopta (Ryzen 9 7940HS) denediklerimiz:

| Anahtar | Sonuç |
|---|---|
| `WIDE_THREADS=8` | Doku yenilemeleri biraz hızlandı ama FPS değişmedi. Önerilmez. Bunun yerine daha az iş parçacığı işe yaradı, bkz. [Kurulum → Performans ayarları](kurulum.md#6-performans-ayarları-8-çekirdek--16-iş-parçacıklı-işlemciler). |
| `TEXTURES_IN_PC=0` | Doku taşması durdu ama açık dünyada siyah ya da eksik dokular çıktı. Önerilmez. |
| `LEVELS_ON_DEMAND=1` ("Detail on demand") | Belirgin bir fark olmadı. |

## FPS beklentisi

Oyun 30 FPS'e kilitli olduğu için alabileceğiniz en yüksek değer 30'dur. FPS'i çoğunlukla işlemci belirler.

| Ekran kartı | İşlemci | RAM | Profil | Sonuç | Kaynak |
|---|---|---|---|---|---|
| RTX 4070 SUPER 12 GB | Ryzen 7 7800X3D | 32 GB | Series X | ~30 FPS | Foxhound'un test bilgisayarı |
| RTX 4070 SUPER | Ryzen 7 5800X3D | 32 GB DDR4 | belirtilmemiş | ~30 FPS, sık takılma | Foxhound README |
| RTX 4070 SUPER | Core i5-12600KF | 32 GB DDR4 | belirtilmemiş | prologda 10–15 FPS | Foxhound README |
| RTX 3080 12 GB | Ryzen 7 5700X | 32 GB DDR4 | belirtilmemiş | ~15 FPS | Foxhound README |
| RTX 4070 Laptop 8 GB | Ryzen 9 7940HS | 32 GB | Series S, DLSS Performance | ortalama 12–14 FPS, çatışmada daha düşük | Bizim ölçümümüz (v0.8.2) |
| RTX 4070 Laptop 8 GB | Ryzen 9 7940HS | 32 GB | Series S, DLSS Performance, FG açık, [performans ayarları](kurulum.md#6-performans-ayarları-8-çekirdek--16-iş-parçacıklı-işlemciler) | taban ~15,5 FPS, ekranda 25–55 FPS | Bizim ölçümümüz (optimize derleme) |

Kendi sonuçlarınızı issue olarak gönderirseniz tabloya ekleriz.

## Ayarlarım neden geri dönüyor?

Launcher açıkken `launcher.ini` dosyasını elle değiştirirseniz launcher kapanırken kendi değerlerini dosyaya geri yazar. Ayarları **launcher'ın kendi ekranından** değiştirin ya da dosyayı launcher kapalıyken düzenleyin.
