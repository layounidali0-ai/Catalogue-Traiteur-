$ErrorActionPreference = 'Stop'
$p = 'catalogue.html'
$raw = [IO.File]::ReadAllBytes($p)
$enc = [Text.Encoding]::GetEncoding(28591)
$s = $enc.GetString($raw)
$first = $s.IndexOf('Brochette de Poulpe')
$second = $s.IndexOf('Brochette de Poulpe', $first + 1)
$third = $s.IndexOf('Brochette de Poulpe', $second + 1)
$end = $s.IndexOf('</article>', $third)
$new = '    <article class="card" data-cat="chaud mer">' + "`n" +
       '      <div class="media"><img src="Images/Poulpe.jpeg" alt="Brochette de Poulpe" loading="lazy"><span class="tag">Sur commande</span></div>' + "`n" +
       '      <div class="body"><h3>Brochette de Poulpe</h3><p>Brochette de poulpe marin' + [char]0xE9 + ' ' + [char]0xE0 + ' la sauce karkenis, grill' + [char]0xE9 + 'e et servie sur brochette.</p><div class="price">6,5 DT <small>la pi' + [char]0xE9 + 'ce</small></div></div>' + "`n" +
       '    </article>'
$t = $s.Substring(0, $first) + $new + $s.Substring($end)
$enc2 = [Text.Encoding]::GetEncoding(28591)
[IO.File]::WriteAllBytes($p, $enc2.GetBytes($t))
Write-Output "ecrit"