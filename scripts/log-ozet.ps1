# Foxhound logunun kisa ozeti: FPS dagilimi, ekran karti doluluk orani, bellek uyarilari.
# Kullanim: powershell -ExecutionPolicy Bypass -File .\log-ozet.ps1            (en yeni log)
#           powershell -ExecutionPolicy Bypass -File .\log-ozet.ps1 -Log <dosya>
param([string]$Log)

if (-not $Log) {
    $dir = Join-Path $env:LOCALAPPDATA 'foxhound\logs'
    $f = Get-ChildItem $dir -Filter 'foxhound-*.log' -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if (-not $f) { Write-Host "Log bulunamadi: $dir" -ForegroundColor Red; exit 1 }
    $Log = $f.FullName
}
Write-Host "Log: $(Split-Path $Log -Leaf)  ($([math]::Round((Get-Item $Log).Length/1MB,1)) MB)" -ForegroundColor Cyan

function Get-Median([double[]]$a) {
    if ($a.Count -eq 0) { return $null }
    $s = $a | Sort-Object
    $m = [int][math]::Floor($s.Count / 2)
    if ($s.Count % 2) { return $s[$m] } else { return ($s[$m - 1] + $s[$m]) / 2 }
}

$fps = New-Object System.Collections.Generic.List[double]
$busy = New-Object System.Collections.Generic.List[double]
$pressure = 0; $inPc = 0; $header = $null
$esc = [char]27

foreach ($line in [System.IO.File]::ReadLines($Log)) {
    if (-not $header -and $line.StartsWith('# launcher')) { $header = $line }
    if ($line.Contains(' ms/frame')) {
        $clean = $line -replace "$esc\[[0-9;]*m", ''
        if ($clean -match '(\d+(?:\.\d+)?) fps, (\d+(?:\.\d+)?) ms/frame') { $fps.Add([double]$Matches[1]) }
    }
    if ($line.Contains('% busy')) {
        $clean = $line -replace "$esc\[[0-9;]*m", ''
        if ($clean -match 'card about (\d+)% busy') { $busy.Add([double]$Matches[1]) }
    }
    if ($line.Contains('memory pressure')) { $pressure++ }
    if ($line.Contains('in PC memory')) { $inPc++ }
}

if ($header) {
    # Oyun klasoru yolunu gizle
    $h = $header -replace '[A-Za-z]:\\[^;]*', '<yol>'
    if ($h.Length -gt 160) { $h = $h.Substring(0, 160) + ' ...' }
    Write-Host $h
}

if ($fps.Count -gt 0) {
    $n = $fps.Count
    $under10 = ($fps | Where-Object { $_ -lt 10 }).Count
    $under20 = ($fps | Where-Object { $_ -lt 20 }).Count
    $at28 = ($fps | Where-Object { $_ -ge 28 }).Count
    "FPS: ortanca {0:N1} | en dusuk {1:N1} | olcum sayisi {2}" -f (Get-Median $fps.ToArray()), ($fps | Measure-Object -Minimum).Minimum, $n
    "  10 FPS alti: %{0:N0} | 20 FPS alti: %{1:N0} | 28 FPS ve ustu: %{2:N0}" -f (100*$under10/$n), (100*$under20/$n), (100*$at28/$n)
} else { "FPS satiri bulunamadi (Log ayarini Full yapin)." }

if ($busy.Count -gt 0) {
    $b = Get-Median $busy.ToArray()
    "Ekran karti mesgul (ortanca): %{0:N0}" -f $b
    if ($b -ge 85) { "  -> Darbogaz ekran kartinda: DLSS'i bir kademe dusurun ya da Series S'e gecin." }
    elseif ($b -le 65) { "  -> Darbogaz buyuk ihtimalle islemcide: grafik ayarini dusurmek pek fark etmez." }
}

"PC bellegine tasan doku satirlari: {0}" -f $inPc
"Bellek baskisi uyarisi: {0}" -f $pressure
if ($pressure -gt 0) { "  -> Sayfa dosyasini ve arka plan programlarini kontrol edin." }
