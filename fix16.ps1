$ErrorActionPreference = 'Stop'
$p = 'catalogue.html'
$raw = [IO.File]::ReadAllBytes($p)
$enc = [Text.Encoding]::GetEncoding(28591)
$s = $enc.GetString($raw)
$start = $s.IndexOf('<div class="media"><img src="Images/Poulpe.jpeg"')
$end = $s.IndexOf('</article>', $start) + '</article>'.Length
$before = $s.Substring(0, $start)
$after = $s.Substring($end)
$card = '    <article class="card" data-cat="chaud mer">' + "`n" +
        '      <div class="media"><img src="Images/Poulpe.jpeg" alt="Brochette de Poulpe" loading="lazy"><span class="tag">Sur commande</span></div>' + "`n" +
        '      <div class="body"><h3>Brochette de Poulpe</h3><p>Brochette de poulpe marin' + [char]0xE9 + ' ' + [char]0xE0 + ' la sauce karkenis, grill' + [char]0xE9 + 'e et servie sur brochette.</p><div class="price">6,5 DT <small>la pi' + [char]0xE9 + 'ce</small></div></div>' + "`n" +
        '    </article>'
$t = $before + $card + $after
$enc2 = [Text.Encoding]::GetEncoding(28591)
[IO.File]::WriteAllBytes($p, $enc2.GetBytes($t))
Write-Output "ecrit"
Write-Output ("before end: " + $after.Substring(0, [Math]::Min(80, $after.Length)))