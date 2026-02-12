$raw = Get-Content ./input.txt
$entries = [System.Collections.Arraylist]::new()
$dates = [System.Collections.Arraylist]::new()
$guards = @{}
$raw | Foreach-Object {
  $temp = [pscustomobject]@{
    Date      = $_.Split()[0].Trim('[')
    Time      = $_.Split()[1].Trim(']')
    Entry     = $_.Split()[2..($_.Split().Count - 1)]
  }
  $entries.Add($temp) | Out-Null
}

# Sort Entries
$entries = $entries | Sort-Object -Property Date,Time

$entries | ? {$_.Entry -contains "asleep"} | Add-Member -Type NoteProperty -Name "Type" -Value "sleep" | Out-Null
$entries | ? {$_.Entry -contains "wakes"} | Add-Member -Type NoteProperty -Name "Type" -Value "awake" | Out-Null
$entries | ? {$_.Entry -contains "Guard"} | Add-Member -Type NoteProperty -Name "Type" -Value "guard" | Out-null

$entries | ? {$_.Type -eq 'guard'} | ? {$_.Entry[1].Trim('#') -notin $guards.keys} | %{$guards.Add($_.Entry[1].Trim('#'), 0)}

$entries | ForEach-Object {
  $tempdate = $_.Date
  00..60
}

