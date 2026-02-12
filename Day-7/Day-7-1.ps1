$raw = Get-Content ./input.txt

$steps = @{}

$raw | ForEach-Object {
  $line = $_
  $tID = $line.Split()[7]
  $tReq = $line.Split()[1]
  if ($tID -in $steps.Keys) {
    $steps[$tID] += $tReq
  }
  else {
    $steps.Add($tID,"$tReq")
  }
  if ($tReq -notin $steps.Keys) {
    $steps.add($tReq, "")
  }
}

$steps.Keys | ForEach-Object {
  Write-Host ("Step {0} requires steps {1} to be completed." -f $_,$steps[$_])
}

$order = ""
Do {
  # Find steps ready to be done.
  $ready = [System.Collections.ArrayList]::new()
  $steps.Keys | ForEach-Object {
    if ($steps[$_] -eq "") {
      $ready.Add("$_") | Out-Null
    }
  }

  # Sort ready steps
  $ready.Sort()

  # Do the next step.
  $step = $ready.Item(0)
  $ready.RemoveAt(0)
  $order += $step
  $steps.Remove($step)
  ForEach($stepID in @($steps.Keys)) {
    $steps.Set_Item($stepID, $steps[$stepID].Replace("$step",""))
  }
  
  Write-Host ("Step {0} taken." -f $step)

} While ($steps.Count -gt 0)

Write-Host ("Order of steps taken is: [$order].")
