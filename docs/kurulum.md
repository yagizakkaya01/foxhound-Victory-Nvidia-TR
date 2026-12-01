# Kurulum

## Gereksinimler

| | En az | Önerilen |
|---|---|---|
| Ekran kartı | NVIDIA RTX (DLSS için), 8 GB | RTX 40 serisi, 12 GB ve üstü |
| İşlemci | AVX2 destekli | Hızlı çekirdekli, büyük L3 önbellekli (ör. Ryzen X3D) |
| RAM | 32 GB | 32 GB ve üstü |
| RAM + sayfa dosyası | **52 GB** | 55 GB ve üstü |
| Disk | SSD | NVMe SSD; oyun ve önbellek için ~250 GB boş yer |
| Windows | Windows 10 22H2 (D3D12 Agility SDK ile) | Windows 11 |
| Oyun | Meşhur Araba Çalma oyununun kendi Xbox Series kopyanız, Foxhound'un desteklediği sürüm | |

## 1. Foxhound'u indirin

- [Sürümler](https://github.com/readmet3xt-lab/foxhound/releases) sayfasından `foxhound-windows-x64.zip` dosyasını indirin.
- SSD'de bir klasöre açın. İçinden `Foxhound.exe` (launcher) ve `victory.exe` (katman) çıkar.
- Windows "bilinmeyen yayıncı" uyarısı verirse **Ek bilgi → Yine de çalıştır**'a basın. İsterseniz dosyanın SHA-256 değerini sürüm sayfasındakiyle karşılaştırabilirsiniz:

```powershell
Get-FileHash .\victory.exe -Algorithm SHA256
```

Foxhound'u yalnızca kendi GitHub sürüm sayfasından indirin. Forumlarda dolaşan, içine başka DLL'ler eklenmiş paketleri kullanmayın.

## 2. DLSS için Streamline

NVIDIA'nın lisansı Streamline'ın Foxhound'la birlikte dağıtılmasına izin vermiyor, bu yüzden bir kereliğine kendiniz indirmeniz gerekiyor:

1. [NVIDIA-RTX/Streamline sürümlerinden](https://github.com/NVIDIA-RTX/Streamline/releases) Foxhound'un istediği sürümü indirin. Hangi sürümün gerektiği Foxhound README'sinde yazar. v0.8.2 için bu `streamline-sdk-v2.14.16.zip`.
2. İndirdiğiniz dosyayı bir klasöre açın.
3. Launcher'da **Streamline folder** satırındaki düğmeye basıp bu klasörü seçin. Klasörü `Foxhound.exe`'nin yanına `streamline` adıyla koyarsanız launcher onu kendisi bulur.

Bu adım yapılmadan DLSS ve Frame Generation seçenekleri gri kalır.

## 3. Sayfa dosyası

Oyun çalışırken toplam ~48 GB bellek ayırır. RAM ile sayfa dosyasının toplamı 52 GB'ın altındaysa oyun "Failed to allocate" hatasıyla kapanabilir. 32 GB RAM'iniz varsa sayfa dosyasını **SSD'de en az 24 GB, en çok 32 GB** olarak sabitleyin.

**Hazır betikle:** [scripts/sayfa-dosyasi.ps1](../scripts/sayfa-dosyasi.ps1) dosyasını yönetici PowerShell'de çalıştırın.

**Elle:** Başlat'a "Gelişmiş sistem ayarlarını görüntüle" yazın → Performans bölümünde **Ayarlar** → Gelişmiş → Sanal bellek bölümünde **Değiştir**:
- "Tüm sürücüler için disk belleği dosyası boyutunu otomatik olarak yönet" işaretini kaldırın.
- SSD'yi seçin, **Özel boyut**'u işaretleyin: başlangıç 24576 MB, en çok 32768 MB. Ardından **Ayarla**'ya basın.
- Diğer sürücüler için **Disk belleği dosyası yok** seçin.
- Bilgisayarı yeniden başlatın.

Ayarın tuttuğunu kontrol etmek için şu komutu çalıştırın. Sonuç ~55 GB veya üstü olmalı:

```powershell
"{0:N1} GB" -f ((Get-CimInstance Win32_OperatingSystem).TotalVirtualMemorySize/1MB)
```

## 4. GPU zamanlaması ve güç ayarları

- Ayarlar → Sistem → Ekran → Grafik → Varsayılan grafik ayarları → **Donanım hızlandırmalı GPU zamanlaması: Açık**. DLSS Frame Generation bu ayar olmadan çalışmaz. Ayarı değiştirdiyseniz bilgisayarı yeniden başlatın.
- Laptop kullanıyorsanız **prize takılıyken** oynayın. Üreticinin uygulamasında Turbo/Performans modunu, Windows'ta da **En iyi performans** güç modunu seçin.
- Hibrit laptoplarda (Radeon/Intel + NVIDIA) katman NVIDIA kartı kendisi seçer. NVIDIA Denetim Masası'nda `victory.exe` için ayrı bir profil açmanız **önerilmez**.
- NVIDIA sürücüsünü güncel tutun.

## 5. İlk açılış

1. `Foxhound.exe`'yi açın. İlk açılışta oyun klasörünüzü sorar ve masaüstüne bir kısayol koyar.
2. Ayarları [ayarlar](ayarlar.md) sayfasındaki gibi yapıp **Play**'e basın.
3. Yükleme ekranında önce shader'lar çevrilir (2–5 dakika), sonra pipeline'lar derlenir. İlk derleme işlemcinize göre **40–60 dakika** sürebilir. **Skip'e basmayın**, basarsanız oyun sırasında takılmalar yaşarsınız.
4. Daha önce hiç görmediğiniz bir sahneye ilk girdiğinizde yaklaşık bir dakika boyunca takılma ve eksik nesneler görebilirsiniz. Bu her sahnede yalnızca bir kere olur, çünkü sonraki açılışlarda launcher o sahnenin pipeline'larını önceden derler.
5. Oyun içinde **F1** ayar menüsünü açar. Oyundan "Quit the game" ile çıkın ki log düzgün kapansın.

Profili (Series S / Series X), Foxhound sürümünü ya da NVIDIA sürücüsünü değiştirdiğinizde derlemenin bir kısmı yeniden yapılır.

## Dosyaların yerleri

| Ne | Nerede |
|---|---|
| Launcher ayarları | `%LOCALAPPDATA%\foxhound\launcher.ini` |
| Loglar | `%LOCALAPPDATA%\foxhound\logs` |
| Oyun kayıtları | `%LOCALAPPDATA%\victory\data` (Foxhound sürümü değişse de korunur) |
| Shader ve pipeline önbelleği | `%LOCALAPPDATA%\victory` |
