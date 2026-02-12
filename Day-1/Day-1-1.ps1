$raw = Get-Content ./input.txt
$freq = 0
$freqs = @()
$res = 0
while ($res -eq 0) {
  $raw | ForEach-Object {$freq += [int]$_; if($freqs -contains $freq){$res = $freq; Write-Host $res}; $freqs += $freq}
}
Write-Host $freq