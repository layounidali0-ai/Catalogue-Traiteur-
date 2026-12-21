$ErrorActionPreference = 'Stop'
$p = 'catalogue.html'
$raw = [IO.File]::ReadAllBytes($p)
$enc = [Text.Encoding]::GetEncoding(28591)
$s = $enc.GetString($raw)
$bad = 'marin' + [char]0xC3 + [char]0x83 + [char]0x83 + [char]0xC3 + [char]0xA9 + ' ' + [char]0xC3 + [char]0x83 + ' ' + [char]0xC3 + [char]0xA0 + ' la sauce karkenis'
Write-Output ("bad found: " + $s.Contains($bad))
$good = $s.Replace($bad, 'marin' + [char]0xE9 + ' ' + [char]0xE0 + ' la sauce karkenis')
$bad2 = 'la pi' + [char]0xC3 + [char]0x83 + [char]0xA8 + 'ce'
Write-Output ("bad2 found: " + $good.Contains($bad2))
$good = $good.Replace($bad2, 'la pi' + [char]0xE9 + 'ce')
$enc2 = [Text.Encoding]::GetEncoding(28591)
[IO.File]::WriteAllBytes($p, $enc2.GetBytes($good))
Write-Output "ecrit"