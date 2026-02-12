$raw = Get-Content ./input.txt
$twoLet = 0
$threeLet = 0
$raw | ForEach-Object {
  $ref = $_
  $raw | ForEach-Object {
    $same = 0
    $check = $_
    0..($ref.Length) | ForEach-Object {
      if($ref[$_] -ne $check[$_]) {$same++}
    }
    if ($same -eq 1) {Write-Host ("{0} and {1} are the same except 1 char" -f $ref, $check)}
  }
}