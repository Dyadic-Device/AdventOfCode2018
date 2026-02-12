$raw = Get-Content ./input.txt

$poly = $raw

Do {
  $react = $false
  Write-Host "Entering Loop."
  for ($foo = 1; $foo -lt $poly.Length; $foo++) {
    $diff = [math]::Abs([char]$poly[($foo-1)] - [char]$poly[$foo])
    if (($diff -eq 32)) {

      Write-Host "Removing $($poly.Substring(($foo-1), 2)) at index $($foo-1)."

      $poly = $poly.Remove(($foo-1), 2)
      $foo--
      $react = $true
    }
  }
} while ($react)

Write-Host "Final Poly is $poly with length $($poly.Length)."