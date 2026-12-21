$ErrorActionPreference = 'Stop'
$p = 'catalogue.html'
$raw = [IO.File]::ReadAllBytes($p)
$enc = [Text.Encoding]::GetEncoding(28591)
$s = $enc.GetString($raw)
$i = $s.IndexOf('Brochette de Poulpe')
$j = $s.IndexOf('Brochette de Poulpe', $i + 1)
$end = $s.IndexOf('</article>', $j)
if ($end -lt 0) {
    $end = $s.IndexOf('</article></article>', $j)
}
$end = $end + '</article>'.Length
$t = $s.Substring(0, $j) + 'Brochette de Poulpe</h3><p>Brochette de poulpe marin' + [char]0xE9 + ' ' + [char]0xE0 + ' la sauce karkenis, grill' + [char]0xE9 + 'e et servie sur brochette.</p><div class="price">6,5 DT <small>la pi' + [char]0xE9 + 'ce</small></div></div>' + $s.Substring($end)
$enc2 = [Text.Encoding]::GetEncoding(28591)
[IO.File]::WriteAllBytes($p, $enc2.GetBytes($t))
Write-Output "ecrit"