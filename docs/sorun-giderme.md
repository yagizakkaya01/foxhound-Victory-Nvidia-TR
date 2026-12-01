# Sorun giderme

## Log nerede?

`%LOCALAPPDATA%\foxhound\logs` klasöründeki **en yeni** `foxhound-*.log` dosyası son oyun oturumunun logudur. Launcher'daki "Logs" düğmesi bu klasörü açar. Log ayrıntısını launcher'da **Log: Full** yaparsanız daha çok bilgi yazılır.

Hızlı bir özet için şu betiği kullanabilirsiniz: [scripts/log-ozet.ps1](../scripts/log-ozet.ps1)

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\log-ozet.ps1
```

## Logda neye bakılır?

| Logdaki satır | Anlamı |
|---|---|
| `# launcher 0.8.2.0; card: ... console=series-s ...` | Logun en başında yer alır: hangi kart ve profil kullanıldı, hangi anahtarlar açık. |
| `20.3 fps, 49.1 ms/frame (...)` | Her birkaç saniyede bir yazılan FPS ve kare süresi. 33,3 ms = 30 FPS. |
| `the card about 74% busy by this count` | Ekran kartının ne kadar meşgul olduğu. **Düşükse (%40–60) ve FPS de düşükse darboğaz işlemcidedir.** %85'in üstündeyse darboğaz ekran kartındadır: DLSS'i bir kademe düşürün ya da Series S'e geçin. |
| `... the submitting thread ...` | Kareyi hazırlayan iş parçacığının harcadığı süre. 33 ms'in üstündeyse 30 FPS'e ulaşılamaz. |
| `... in PC memory ...` | VRAM yetmediği için PC belleğinde oluşturulan dokular. Bu satırlar sık geliyorsa VRAM taşıyor demektir. |
| `host memory pressure` | RAM daralıyor. Sayfa dosyasını kontrol edin, arka plandaki programları kapatın. |

## Sık görülen sorunlar

**Oyun ağır çekimde gibi.**
FPS 30'un altında demektir. Oyun dünyayı her karede sabit bir adım ilerletir, bu yüzden 30 FPS'in altında her şey yavaşlar. Önce profili Series S yapıp DLSS Performance'ı seçin, sonra logdaki "busy" değerine bakın.

**İlk açılışta çok takılıyor, nesneler ve yüzler eksik.**
Normal. Yeni sahnelerin pipeline'ları oyun sırasında derleniyor. Performansı ikinci açılışta değerlendirin. Derleme sırasında Skip'e bastıysanız oyunu bir kez kapatıp açın.

**"Failed to allocate ..." hatasıyla kapanıyor.**
Bellek yetmiyor. RAM ile sayfa dosyasının toplamı en az 52 GB olmalı: [kurulum § 3](kurulum.md#3-sayfa-dosyası).

**DLSS ve Frame Generation gri.**
Streamline klasörü seçilmemiş: [kurulum § 2](kurulum.md#2-dlss-için-streamline).

**Frame Generation açık ama ekrandaki görüntü değişmiyor.**
GPU zamanlamasının açık olduğundan emin olun. Logda "0 presents with it on" yazıyorsa FG hiç devreye girmemiştir. Frame rate'i 30'da deneyin.

**Açık dünyada dokular siyah ya da eksik.**
Further switches kutusunda `TEXTURES_IN_PC=0` gibi bir anahtar varsa silin.

**Ayarlarım geri dönüyor.**
Launcher kapanırken kendi ayarlarını dosyaya geri yazar. Ayarları launcher'ın kendi ekranından değiştirin.

**Antivirüs `Foxhound.exe`'yi işaretliyor.**
Programlar imzasız olduğu için bazı makine öğrenmesi tabanlı motorlar uyarı verebilir. Dosyaların SHA-256 değerini Foxhound'un sürüm sayfasındakiyle karşılaştırın. Değerler tutuyorsa dosyalar resmi sürümdür.

**Forumda "başka bir oyunun D3D12 dosyalarını kopyaladım, FPS arttı" diye bir yorum gördüm.**
Foxhound, Microsoft'un D3D12 Agility SDK'sını zaten kendi yanındaki `D3D12` klasöründen yükleyebiliyor. İmzalı bir kopyasını `victory.exe get-d3d12` komutuyla indirebilirsiniz. Başka oyunlardan ya da torrent paketlerinden DLL kopyalamayın. Bu en iyi ihtimalle birkaç FPS kazandırır, en kötü ihtimalle güvenlik riski taşır. Paylaşılan ekran görüntülerinde FPS'in yüksek göründüğü yerler çoğunlukla ara sahnelerdir.

## Hata bildirme

Önce bu repoda bir issue açabilirsiniz. Sorun Foxhound'un kendisindeyse [Foxhound issue'larına](https://github.com/readmet3xt-lab/foxhound/issues) İngilizce yazın. Foxhound'un kuralı gereği **oyunun adını, exe adını, sürüm numarasını ve kopyanın nereden geldiğini yazmayın.** Log eklerken içindeki oyun klasörü yolunu silin. İstenen bilgiler: ekran kartı, işlemci, RAM, sürücü sürümü, launcher ayarları ve log.
