clear
$input=Get-Content ./2026/puzzel4.txt




function analyse($code) {
    $stripstart=0
    $result=-1
 
    if ($code.StartsWith('?')) {
        while ($code.StartsWith('?')) {
            $code=$code.substring(1)
            $stripstart++
        }
    }

    if ($code.EndsWith('?')) {
        while ($code.EndsWith('?')) {
            $code=$code.substring(0,$code.length-1)
        }
    }

    if ($code -eq '') {
        return 1
    } else {
        for($i=1; $i -lt $code.length; $i++) {
            $result=$i
            $referentie=$code.Substring(0,$i)
            $rest=$code.Substring($i)

            #Write-Host ('{0,15} : {1}' -f $i, $code.Length)

            for($j=0; $j -lt $rest.length; $j++) {
                $char=$rest.substring($j,1)
                $ref=$referentie.substring($j % $i,1)

                if ($ref -eq '?') {
                    if ($char -ne '?') {
                        $referentie=$code.Remove($j % $i, 1).Insert($j % $i, $char)
                    }
                } elseif ($ref -ne $char) {
                    if ($char -ne '?') {
                        $result=-1
                    }
                }
                #Write-Debug ('test {0} : {1} = {2}    {3}' -f $referentie, $ref, $char, $result)
            }
            if ($result -ne -1) {
                return $result
            }
        }
    }

    return $code.Length
}


$Start=[DateTime]::Now
$count=0
$input|foreach-Object {
    $count+=analyse $_
}
Write-Host "Antwoord 1: $count    (seconden: $((([DateTime]::Now - $start).TotalSeconds)))"

$Start=[DateTime]::Now
$count=analyse ($input -join '')
Write-Host "Antwoord 2: $count    (seconden: $((([DateTime]::Now - $start).TotalSeconds)))"
