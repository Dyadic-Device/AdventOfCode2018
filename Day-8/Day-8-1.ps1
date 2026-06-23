$raw = Get-Content ./sample.txt
$split = $raw.Split()

function parseNode([int[]] $in){
  $children = $in[0]
  $meta = $in[1]
  $rest = $in[2..$($in.Count - 1 - $meta)]
  $ret = 0
  0..$children | ForEach-Object {
    $ret += parseNode($rest)
  }
  $ret 
}

Write-Host $split
Write-Host $(ParseNode($split))
Write-Host $split[0]
Write-Host $split[1]
Write-Host $split[2..$($split.Count - 1 - $split[1])]
