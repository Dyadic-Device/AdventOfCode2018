$raw = Get-Content ./input.txt
$twoLet = 0
$threeLet = 0
$raw | ForEach-Object {
  $ID = $_
  $two = $false
  $three = $false
  97..122 | ForEach-Object {
    if($ID -match "\b(?:[^$([char]$_)\W]*$([char]$_)){2}[^$([char]$_)\W]*\b") {$two = $true}
    if($ID -match "\b(?:[^$([char]$_)\W]*$([char]$_)){3}[^$([char]$_)\W]*\b") {$three = $true}
  }
  if ($two) {$twoLet++; Write-Host "$ID has 2 letters matching."}
  if ($three) {$threeLet++; Write-Host "$ID has 3 letters matching."} 
}
Write-Host $twoLet
Write-Host $threeLet
Write-Host ($twoLet * $threeLet)