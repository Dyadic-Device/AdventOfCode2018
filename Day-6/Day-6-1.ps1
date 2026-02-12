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

$coords | %{
  Write-Host "Coord is $($_.x),$($_.y)."
}

# Populate Field
0..$($field.Count - 1) | ForEach-Object {
  $foo = $_
  0..$($field[$foo].Count - 1) | ForEach-Object {
    $bar = $_
    $minDist = [Int]::MaxValue
    $coords | forEach-Object {
      $tempcoord = [coord]::new()
      $tempcoord.x = $foo
      $tempcoord.y = $bar
      $tempdist = dist $tempcoord $_
      if ($tempdist -lt $mindist) {
        $mindist = $tempdist
        $field[$foo][$bar] = $coords.IndexOf($_)
      } 
      elseif ($tempdist -eq $mindist) {
        $field[$foo][$bar] = $coords.Count
      }
    }
  }
}

# remove edge cases
$badcoords = @()
0..$($field.Count - 1) | ForEach-Object {
  $foo = $_
  0..$($field[$foo].Count - 1) | ForEach-Object {
    $bar = $_
    if (($foo -eq 0) -or ($foo -eq ($field.Count - 1)) -or ($bar -eq 0) -or ($bar -eq ($field[$foo].Count - 1))) {
      $badcoords += $field[$foo][$bar]
    }
  }
}

# count up area of each remaining coord
$coords | ForEach-Object {
  $count = 0
  $index =  $coords.IndexOf($_)
  $field | ForEach-Object {
    $_ | ForEach-Object {
      if ($_ -eq $index) {$count++}
    }
  }
  $isBad = $coords.IndexOf($_) -in $badcoords
  Write-Host "Coord $($_.x),$($_.y) has area $count. This coord's badness is $isBad."
}