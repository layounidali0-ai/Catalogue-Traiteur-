$ErrorActionPreference = 'Stop'
$p = 'catalogue.html'
$raw = [IO.File]::ReadAllBytes($p)
$enc = [Text.Encoding]::GetEncoding(28591)
$s = $enc.GetString($raw)
$pos = $s.IndexOf('Brochette de Poulpe')
$end = $s.IndexOf('</div></div>', $pos) + '</div></div>'.Length
$good = 'Brochette de poulpe marin' + [char]0xE9 + ' ' + [char]0xE0 + ' la sauce karkenis, grill' + [char]0xE9 + 'e et servie sur brochette.'
$t = $s.Substring(0, $pos) + 'Brochette de Poulpe</h3><p>' + $good + '</p><div class="price">6,5 DT <small>la pi' + [char]0xE9 + 'ce</small>' + $s.Substring($end)
$enc2 = [Text.Encoding]::GetEncoding(28591)
[IO.File]::WriteAllBytes($p, $enc2.GetBytes($t))
Write-Output "ecrit"