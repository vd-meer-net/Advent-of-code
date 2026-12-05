$invoer=Get-Content ./2026/puzzel1.txt

($invoer|Group-Object|Sort-Object Count -Descending|Select-Object -First 3).Name -join '*'|Invoke-Expression

($invoer|Group-Object|Sort-Object Count|Select-Object -First 3).Name -join '*'|Invoke-Expression