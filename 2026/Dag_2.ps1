clear
$stappen=Get-Content "./2026/puzzel2.txt"

function SorteerLetters {
    Param (
        [string]$program
    )
    $layout="roygbv"
    $count=@{}
    $count['r']=''
    $count['o']=''
    $count['y']=''
    $count['g']=''
    $count['b']=''
    $count['v']=''


    for($i=0; $i -lt $program.length; $i++) {
#        Write-Host ("{0}: 1-{1}" -f $program.Substring($i,1), $count[$program.Substring($i,1)])
        $count[$program.Substring($i,1)] += $program.Substring($i,1)
#        Write-Host ("{0}: 2-{1}" -f $program.Substring($i,1), $count[$program.Substring($i,1)])
    }

    $newprogram=''
    for($i=0; $i -lt $layout.length; $i++) {
        $letter=($layout+$layout).substring(6-$i,1)
        if ($count.ContainsKey($letter)) {
#           Write-Host ("{0}: {1}" -f $letter, $count[$letter])
            $newprogram+=$count[$letter]
        } else {
#            Write-Host ("{0}: xxxx" -f $letter)
        }
    }
    return $newprogram
}

function TelStappen {
Param (
    [string]$program
)
    $todo=@{}

    # Bouw matrix
    for($i=0; $i -lt $layout.length; $i++) {
        for($j=0; $j -lt $layout.length; $j++) {
            $stap=$j-$i
            if ($stap -le 0) {$stap+=6}
            $todo[$layout[$i]+$layout[$j]]=$stap;
        }
    }

    $gedaan=($layout+$layout).IndexOf($program[0],1);
    for($i=0; $i -lt $program.length-1; $i++) {
        $gedaan+=$todo[$program.substring($i,2)]
#        write-host ('{0} => {1} : {2}' -f $program.substring($i,2), $todo[$program.substring($i,2)], $gedaan)
    }
    return $gedaan
}
$Start=[DateTime]::Now
$count=TelStappen -program $stappen
Write-Host "Antwoord 1: $count    (seconden: $((([DateTime]::Now - $start).TotalSeconds)))"

$Start=[DateTime]::Now
$count=TelStappen -program (sorteerLetters -program $stappen)
Write-Host "Antwoord 2: $count    (seconden: $((([DateTime]::Now - $start).TotalSeconds)))"
