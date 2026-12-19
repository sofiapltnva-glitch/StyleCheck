param([string]$Root = "src")

$errors = 0
$files = Get-ChildItem -Path $Root -Recurse -Include *.cpp
foreach ($f in $files) {
  $inBlock = $false
  $n = 0
  foreach ($raw in (Get-Content -Path $f.FullName -Encoding UTF8)) {
    $n++
    $line = $raw
    if ($inBlock) {
      if ($line.Contains("*/")) {
        $inBlock = $false
        $line = $line.Substring($line.IndexOf("*/") + 2)
      } else { continue }
    }
    while ($line.Contains("/*")) {
      $i = $line.IndexOf("/*")
      $j = $line.IndexOf("*/", $i + 2)
      if ($j -ge 0) {
        $line = $line.Substring(0, $i) + $line.Substring($j + 2)
      } else {
        $line = $line.Substring(0, $i)
        $inBlock = $true
      }
    }
    $indent = [regex]::Match($raw, '^[ \t]*').Value
    if ($indent.Contains("`t")) {
      Write-Host "$($f.FullName):$($n): error STYLE1: tab in indent, use 2 spaces"
      $errors++
    } elseif ($indent.Length % 2 -ne 0) {
      Write-Host "$($f.FullName):$($n): error STYLE1: indent must be a multiple of 2 spaces"
      $errors++
    }
    $code = [regex]::Replace($line, '"(\\.|[^"\\])*"', '""')
    $code = [regex]::Replace($code, '//.*', '')
    if ($code -match '\bwhile\(') {
      Write-Host "$($f.FullName):$($n): error STYLE2: need a space between while and ("
      $errors++
    }
  }
}
if ($errors -gt 0) { exit 1 }
exit 0
