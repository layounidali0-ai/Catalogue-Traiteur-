$ErrorActionPreference = 'Stop'
$p = 'catalogue.html'
$raw = [IO.File]::ReadAllBytes($p)
$enc = [Text.Encoding]::GetEncoding(28591)
$s = $enc.GetString($raw)
$pos = $s.IndexOf('Brochette de Poulpe')
Write-Output ("pos: " + $pos)
$end = $s.IndexOf('</article>', $pos)
$seg = $s.Substring($pos, $end - $pos)
$good = ''
foreach ($ch in $seg.ToCharArray()) {
    if ([char]::IsControl($ch)) { $good += ' '; continue }
    $good += $ch
}
$pre = $s.Substring(0, $pos)
$post = $s.Substring($end)
$enc2 = [Text.Encoding]::GetEncoding(28591)
[IO.File]::WriteAllBytes($p, $enc2.GetBytes($pre + $good + $post))
Write-Output "ecrit"