$raw = Get-Content ./input.txt

0..25 | ForEach-Object {
  $upper = [char]($_+65)
  $lower = [char]($_+97)
  $poly = $raw.Replace("$upper","").Replace("$lower", "")
  #Write-Host "Poly after replacing $upper+$lower is $poly with length $($poly.Length)"

  Do {
    $react = $false
    #Write-Host "Entering Loop."
    for ($foo = 1; $foo -lt $poly.Length; $foo++) {
      $curr = [char]$poly[$foo]
      $last = [char]$poly[($foo-1)]
      $diff = [math]::Abs($last - $curr)
      if (($diff -eq 32)) {

        #Write-Host "Removing $($poly.Substring(($foo-1), 2)) at index $($foo-1)."

        $poly = $poly.Remove(($foo-1), 2)
        $foo--
        $react = $true
      }
    }
  } while ($react)

  Write-Host "Length after removing $upper / $lower is $($poly.Length)."
}

#Write-Host "Final Poly is $poly with length $($poly.Length)."