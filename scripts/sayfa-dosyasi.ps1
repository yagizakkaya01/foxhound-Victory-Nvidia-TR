# Sayfa dosyasini secilen surucude sabit boyuta ayarlar (varsayilan 24-32 GB).
# YONETICI PowerShell'de calistirin, sonra bilgisayari yeniden baslatin.
# Kullanim: powershell -ExecutionPolicy Bypass -File .\sayfa-dosyasi.ps1 -Surucu C
#           (-MinMB 24576 -MaxMB 32768 istege bagli)
param(
    [Parameter(Mandatory = $true)][ValidatePattern('^[A-Za-z]$')][string]$Surucu,
    [int]$MinMB = 24576,
    [int]$MaxMB = 32768
)

$admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $admin) { Write-Host "Bu betik yonetici olarak calistirilmali." -ForegroundColor Red; exit 1 }

$vol = Get-Volume -DriveLetter $Surucu -ErrorAction SilentlyContinue
if (-not $vol) { Write-Host "$($Surucu): surucusu bulunamadi." -ForegroundColor Red; exit 1 }
if ($vol.SizeRemaining -lt ($MaxMB * 1MB + 20GB)) {
    Write-Host ("Uyari: {0}: surucusunde {1:N0} GB bos yer var; sayfa dosyasi icin az olabilir." -f $Surucu, ($vol.SizeRemaining/1GB)) -ForegroundColor Yellow
}

$cs = Get-CimInstance Win32_ComputerSystem
Set-CimInstance -InputObject $cs -Property @{ AutomaticManagedPagefile = $false }
Get-CimInstance Win32_PageFileSetting | Remove-CimInstance
$p = @{ Name = "$($Surucu.ToUpper()):\pagefile.sys"; InitialSize = [uint32]$MinMB; MaximumSize = [uint32]$MaxMB }
New-CimInstance -ClassName Win32_PageFileSetting -Property $p | Out-Null

Get-CimInstance Win32_PageFileSetting | Format-Table Name, InitialSize, MaximumSize
Write-Host "Tamam. Bilgisayari yeniden baslatin." -ForegroundColor Green
Write-Host "Sonra kontrol: (Get-CimInstance Win32_OperatingSystem).TotalVirtualMemorySize/1MB  -> ~55 GB veya ustu"
