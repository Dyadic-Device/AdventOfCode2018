$raw = Get-Content ./sample.txt
$split = $raw.Split()

function ParseNode {
  $children = $args[0][0]
  $metadata = $args[0][1]
  $res = @()
  if ($children -gt 0) {
    0..($children - 1) | ForEach-Object {
      $res += ParseNode $args[0][2..($args[0].Count - 1)] $args[0][0] $args[0][1]
    }
  }
  else {
    for ($i = 0; $i -lt $metadata; $i++) {
      $res += $args[0][$i]
    }
  }
  $res
}

$metadata = ParseNode $split

Write-Host $metadata