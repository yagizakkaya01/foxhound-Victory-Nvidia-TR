# Sistem bilgisi: Foxhound için önemli donanım ve ayarları listeler.
# Kullanım: powershell -ExecutionPolicy Bypass -File .\sistem-bilgisi.ps1

$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
$os  = Get-CimInstance Win32_OperatingSystem
$cs  = Get-CimInstance Win32_ComputerSystem

Write-Host "== Islemci ==" -ForegroundColor Cyan
"{0} | {1} cekirdek / {2} is parcacigi | L3 {3} MB" -f $cpu.Name.Trim(), $cpu.NumberOfCores, $cpu.NumberOfLogicalProcessors, [math]::Round($cpu.L3CacheSize/1024)

Write-Host "== Bellek ==" -ForegroundColor Cyan
"RAM: {0:N1} GB" -f ($cs.TotalPhysicalMemory/1GB)
$commit = $os.TotalVirtualMemorySize/1MB
"RAM + sayfa dosyasi: {0:N1} GB" -f $commit
if ($commit -lt 52) { Write-Host "  UYARI: 52 GB'tan az. Sayfa dosyasini buyutun (sayfa-dosyasi.ps1)." -ForegroundColor Yellow }
foreach ($pf in Get-CimInstance Win32_PageFileSetting) { "Sayfa dosyasi: {0}  {1}-{2} MB" -f $pf.Name, $pf.InitialSize, $pf.MaximumSize }
if ($cs.AutomaticManagedPagefile) { "Sayfa dosyasi: Windows tarafindan yonetiliyor" }

Write-Host "== Ekran karti ==" -ForegroundColor Cyan
$smi = Get-Command nvidia-smi -ErrorAction SilentlyContinue
if ($smi) {
    & $smi.Source --query-gpu=name,memory.total,driver_version --format=csv,noheader
} else {
    foreach ($g in Get-CimInstance Win32_VideoController) { "{0} | surucu {1}" -f $g.Name, $g.DriverVersion }
}
$hags = (Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers' -Name HwSchMode -ErrorAction SilentlyContinue).HwSchMode
"GPU zamanlamasi (HAGS): {0}" -f $(if ($hags -eq 2) { 'Acik' } elseif ($hags -eq 1) { 'Kapali' } else { 'kayit yok (varsayilan; Ayarlar > Ekran > Grafik bolumunden kontrol edin)' })

Write-Host "== Ekran ==" -ForegroundColor Cyan
foreach ($v in Get-CimInstance Win32_VideoController) {
    if ($v.CurrentHorizontalResolution) { "{0}x{1} @ {2} Hz ({3})" -f $v.CurrentHorizontalResolution, $v.CurrentVerticalResolution, $v.CurrentRefreshRate, $v.Name }
}

Write-Host "== Diskler ==" -ForegroundColor Cyan
foreach ($d in Get-PhysicalDisk) { "{0} | {1} | {2:N0} GB" -f $d.FriendlyName, $d.MediaType, ($d.Size/1GB) }
foreach ($v in Get-Volume | Where-Object DriveLetter) {
    "{0}: {1:N0} GB bos / {2:N0} GB" -f $v.DriveLetter, ($v.SizeRemaining/1GB), ($v.Size/1GB)
}

Write-Host "== Windows ==" -ForegroundColor Cyan
"{0} (build {1})" -f $os.Caption, $os.BuildNumber
