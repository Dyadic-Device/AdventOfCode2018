$raw = Get-Content ./sample.txt

$players = [int]$raw.Split()[0]
$last = [int]$raw.Split()[6]

$circle = New-Object System.Collections.Generic.List[Int]
$circle.Add(0)
$circle.Add(1)

$points = @()

1..$players | ForEach-Object {
  $points += 0
}

$currPlayer = 2
$currMarb = 1

2..$last | ForEach-Object {
  $marb = $_
  if(($marb % 23) -eq 0) {
    $points[$currplayer - 1] += $marb
    $remMarb = $circle.IndexOf($currmarb - 7)
    $remPoints = $circle[$remMarb]
    $points[$currplayer - 1] += $remPoints
    $circle.RemoveAt($remMarb)

    Write-Host ("Marble {0} is a multiple of 23 and was not placed, and Marble {1} was removed. Player {2} now has {3} points." -f $marb,$remPoints,$currplayer,$points[$currplayer - 1])
  }
  else {
    $nextIndex = ($circle.IndexOf($currMarb) + 1)
    Write-Host $nextIndex, $circle.count
    $circle.Insert($marb, $nextIndex)
    $currMarb = $nextIndex

    Write-Host ("Marble {0} placed at index {1}`nCurrent Circle is {2}" -f $marb,$nextIndex,$circle)
  }
  $currplayer ++
}

Write-Host ([Array]::Sort($points)[0])
