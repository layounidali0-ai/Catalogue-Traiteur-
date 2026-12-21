$ErrorActionPreference = 'Stop'
$p = 'catalogue.html'
$raw = [IO.File]::ReadAllBytes($p)
$enc = [Text.Encoding]::GetEncoding(28591)
$s = $enc.GetString($raw)
$i = $s.IndexOf('Brochette de Poulpe')
$seg = $s.Substring($i, 300)
$out = ''
foreach ($ch in $seg.ToCharArray()) { $out += [int][char]$ch }
Write-Output $out