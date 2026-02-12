$raw = Get-Content ./input.txt
$field = [Int[][]]::new(1000, 1000)
$raw | Foreach-Object {
  [Int[]]$location = $_.Split()[2].Trim(":").Split(",")
  [Int[]]$size = $_.Split()[3].Split("x")

  Write-Host "Entering claim $($_.Split()[0]): Location = $location; Size = $size."

  #Write-Host "Testing foo = $($Location[0]) to $($location[0] + $size[0])."
  ($location[0])..($location[0] + $size[0]-1) | forEach-Object {
    $foo = $_
    #Write-Host "Testing bar = $($Location[1]) to $($location[1] + $size[1])."
    ($location[1])..($location[1] + $size[1]-1) | forEach-Object {
      $bar = $_
      #Write-Host "Testing location $foo,$bar"
      switch ($field[$foo][$bar]) {
        0 {$field[$foo][$bar] = 1; break}
        1 {$field[$foo][$bar] = 2; break}
        2 {break}
      }
    }
  }
}

$raw | Foreach-Object {
  $claim = $_.Split()[0]
  [Int[]]$location = $_.Split()[2].Trim(":").Split(",")
  [Int[]]$size = $_.Split()[3].Split("x")
  $overlap = $false

  Write-Host "Checking claim ${claim}: Location = $location; Size = $size."

  #Write-Host "Testing foo = $($Location[0]) to $($location[0] + $size[0])."
  ($location[0])..($location[0] + $size[0]-1) | forEach-Object {
    $foo = $_
    #Write-Host "Testing bar = $($Location[1]) to $($location[1] + $size[1])."
    ($location[1])..($location[1] + $size[1]-1) | forEach-Object {
      $bar = $_
      #Write-Host "Testing location $foo,$bar"
      if ($field[$foo][$bar] -eq 2) {
        $overlap = $true
      }
    }
  }

  if (!$overlap) {Write-Host "Claim $claim has no overlaps."}
}