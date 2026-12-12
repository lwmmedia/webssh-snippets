# Automatic services that are not running. Output: 1 count line plus up to 6 names.
$s = @(Get-CimInstance Win32_Service -Filter "StartMode='Auto' AND State<>'Running'")
"auto services stopped: {0}" -f $s.Count
$s | Select-Object -First 6 | ForEach-Object { '  ' + $_.Name }
