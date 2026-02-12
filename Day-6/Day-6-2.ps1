$raw = Get-Content ./input.txt

class coord {
  [int]$x
  [int]$y
}

function dist {
  [Math]::Abs($args[0].x - $args[1].x) + [Math]::Abs($args[0].y - $args[1].y)
}

$field = [Int[][]]::new(400, 400)

$coords = [System.Collections.ArrayList]::new()

$raw | % {
  $temp = [coord]::new()
  $temp.x = $_.Split(",")[0].Trim()
  $temp.y = $_.Split(",")[1].Trim()
  $coords.Add($temp) | out-Null
}

# go through field, for each point, find the total distance to all coords. If total distance is less than 10000, increment
$size = 0
0..$($field.Count - 1) | ForEach-Object {
  $foo = $_
  0..$($field[$foo].Count - 1) | forEach-Object {
    $bar = $_
    $totaldist = 0
    $tempcoord = [coord]::new()
    $tempcoord.x = $foo
    $tempcoord.y = $bar

    Write-Host "Testing total distance from point $foo,$bar."

    $coords | ForEach-Object {
      $totaldist += dist $_ $tempcoord
    }

    Write-Host "$foo,$bar's total distance from all points is $totaldist."
    if ($totaldist -le 10000) {
      $size ++
    }
  }
}

Write-Host "Total region containing all locations with total distance 10000 or less is $size."