$bad = @()
foreach ($f in Get-ChildItem $PSScriptRoot -Filter *.html) {
  $t = [IO.File]::ReadAllText($f.FullName)
  if (-not $t.TrimStart().StartsWith('<!DOCTYPE')) { $bad += "$($f.Name): text before <!DOCTYPE>" }
  if ([regex]::Matches($t, '<html[\s>]').Count -ne 1) { $bad += "$($f.Name): more than one page in the file" }
  foreach ($m in [regex]::Matches($t, '(?:src|href)="([^"#:]+)(?:#[^"]*)?"')) {
    if (-not (Test-Path (Join-Path $PSScriptRoot $m.Groups[1].Value))) { $bad += "$($f.Name): missing $($m.Groups[1].Value)" }
  }
}
if ($bad) { $bad; exit 1 }
'OK: all pages clean, all links resolve'
