# Foxhound / VIctory: NVIDIA için Türkçe rehber

[Foxhound](https://github.com/readmet3xt-lab/foxhound), **Meşhur Araba Çalma oyunu**nun Xbox Series sürümünü **kendi kopyanızdan** Windows'ta çalıştıran VIctory katmanının NVIDIA RTX kartlara göre ayarlanmış sürümüdür. Bu repo, Foxhound'u Türkçe olarak kurmanız, ayarlamanız ve sorunlarını çözmeniz için bir rehberdir.

> **Bu repoda oyuna ait hiçbir dosya, kod ya da içerik yoktur, oyunu indirebileceğiniz bir link de yoktur.** Oyunun kendi yasal kopyanız gerekir. Oyun kopyası isteyen issue'lar cevapsız kapatılır. Bu repo Foxhound, VIctory, NVIDIA, Microsoft ya da oyunun yapımcısıyla bağlantılı değildir.

## İçindekiler

| Belge | Ne var |
|---|---|
| [docs/kurulum.md](docs/kurulum.md) | Foxhound'u indirme, Streamline (DLSS), sayfa dosyası, GPU zamanlaması, ilk derleme |
| [docs/ayarlar.md](docs/ayarlar.md) | Laptop ve masaüstü, 8 GB ve 16 GB kartlar için launcher ayarları, FPS beklentisi |
| [docs/sorun-giderme.md](docs/sorun-giderme.md) | Log okuma, yavaşlığın sebepleri, sık görülen hatalar |
| [scripts/](scripts/) | Hazır PowerShell betikleri: sistem bilgisi, sayfa dosyası, log özeti |

## Hızlı başlangıç

1. [Foxhound sürümlerinden](https://github.com/readmet3xt-lab/foxhound/releases) `foxhound-windows-x64.zip` dosyasını indirip bir **SSD**'ye açın.
2. DLSS için NVIDIA'nın [Streamline SDK](https://github.com/NVIDIA-RTX/Streamline/releases)'sını indirip açın. Ayrıntılar [kurulum](docs/kurulum.md#2-dlss-için-streamline) sayfasında.
3. Sayfa dosyasını ayarlayın: RAM ile sayfa dosyasının toplamı **en az 52 GB** olmalı. Hazır betik: [scripts/sayfa-dosyasi.ps1](scripts/sayfa-dosyasi.ps1).
4. Windows'ta **Donanım hızlandırmalı GPU zamanlaması**'nı açın ve bilgisayarı yeniden başlatın.
5. `Foxhound.exe`'yi açın, oyun klasörünüzü seçin, ayarları [ayarlar](docs/ayarlar.md) sayfasındaki gibi yapın ve **Play**'e basın.
6. İlk açılış uzun sürer, çünkü shader'lar çevrilir ve pipeline'lar derlenir. Bu sırada **Skip'e basmayın**. Performansı ikinci açılışta değerlendirin.

## Önce bilmeniz gerekenler

- **Oyun 30 FPS'e kilitlidir.** FPS 30'un altına düşünce oyun ağır çekimde gibi akar. Bu bir hata değil, oyunun kendi yapısından kaynaklanır.
- **Asıl sınır çoğu zaman işlemcidir.** Her kareyi katmanın tek bir iş parçacığı ("submitting thread") hazırlar. Bu yüzden hızlı çekirdekli, büyük önbellekli işlemciler (ör. X3D) ekran kartından daha çok fark yaratır.
- **8 GB VRAM'li kartlarda** dokular PC belleğine taşar ve ani takılmalara yol açar. 1080p class (Series S) profili bunu en aza indirir.
- **DLSS Frame Generation** 30 FPS'i ekranda 60 gibi gösterir ama oyunu hızlandırmaz. Ancak zaten 28–30 FPS civarındaysanız işe yarar.

## Katkı

Kendi sisteminizde aldığınız sonuçları (ekran kartı, işlemci, RAM, profil, ortalama FPS) bir issue olarak paylaşırsanız [ayarlar](docs/ayarlar.md) sayfasındaki tabloya ekleriz. Lütfen oyunun exe adını ya da kopyanızın nereden geldiğini yazmayın. Log paylaşırken içindeki oyun klasörü yolunu silin.

## Lisans

Metinler ve betikler [MIT](LICENSE) lisansıyla paylaşılıyor. Foxhound ve VIctory'nin kendi lisansı (GPL-3.0) geçerlidir.
