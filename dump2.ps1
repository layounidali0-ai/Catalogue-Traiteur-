$ErrorActionPreference = 'Stop'
$p = 'catalogue.html'
$raw = [IO.File]::ReadAllBytes($p)
$enc = [Text.Encoding]::GetEncoding(28591)
$s = $enc.GetString($raw)
$i = $s.IndexOf('Brochette de Poulpe')
$j = $s.IndexOf('Brochette de Poulpe', $i + 1)
Write-Output ('i=' + $i + ' j=' + $j)
Write-Output ($s.Substring($j, 400))