clear
$invoer=Get-Content ./2026/puzzel7.txt

$Start=[DateTime]::Now

$opgaven=@{}

$ronde=0
Do {
    $ronde++
    Write-Host ('Ronde {0}, bekend: {1}' -f $ronde, $opgaven.Count)

    $overgeslagen=0
    $berekend=0

    $invoer|ForEach-Object {

        $onbekend=0
        $Name=$_.split(' ')[0]
        $value=$null

        if ($Name -eq 'TC') {
            Start-sleep 0.1
        }

        if ($_ -like "*is between*") {
            # DCVWB is between MDC and JGNF

            $p1=$_.split(' ')[3]
            $p2=$_.split(' ')[5]

            if (-not $opgaven.ContainsKey($Name)) {
                $onbekend++
            } else {
                $cn=$opgaven[$Name]
            }
            if (-not $opgaven.ContainsKey($p1)) {
                $onbekend++
            } else {
                $cp1=@([int]$opgaven[$p1][0], [int]$opgaven[$p1][1])
            }
            if (-not $opgaven.ContainsKey($p2)) {
                $onbekend++
            } else {
                $cp2=@([int]$opgaven[$p2][0], [int]$opgaven[$p2][1])
            }

            if ($onbekend -eq 1) {
                if ($opgaven.ContainsKey($Name)) {Write-Debug ('{0,6}: ({1}, {2})' -f $Name, $opgaven[$Name][0], $opgaven[$Name][1])}
                if ($opgaven.ContainsKey($p1)) {Write-Debug ('{0,6}: ({1}, {2})' -f $p1, $opgaven[$p1][0], $opgaven[$p1][1])}
                if ($opgaven.ContainsKey($p2)) {Write-Debug ('{0,6}: ({1}, {2})' -f $p2, $opgaven[$p2][0], $opgaven[$p2][1])}

                if (-not $opgaven.ContainsKey($Name)) {
                    $calcname=$Name
                    $n0=[int](($cp1[0]+$cp2[0])/2)
                    $n1=[int](($cp1[1]+$cp2[1])/2)
                    Write-Debug ("{0} - {1} - {2}" -f $cp1[0], $n0, $cp2[0])
                    $value=@($n0, $n1)
                }
                if (-not $opgaven.ContainsKey($p1)) {
                    #1  n  2
                    #3  5  7
                    $n0=$cn[0]-($cp2[0]-$cn[0])
                    $n1=$cn[1]-($cp2[1]-$cn[1])

                    Write-Debug ("{0} - {1} - {2}" -f $n0, $cn[0], $cp2[0])
                    $value=@($n0, $n1)
                    $calcname=$p1
                }
                if (-not $opgaven.ContainsKey($p2)) {
                    #1  n  2
                    #3  5  7
                    $n0=$cn[0]+($cn[0]-$cp1[0])
                    $n1=$cn[1]+($cn[1]-$cp1[1])
                    Write-Debug ("{0} - {1} - {2}" -f $cp1[0], $cn[0], $n0)
                    $value=@($n0, $n1)
                    $calcname=$p2
                }
            }

        } elseif ($_ -like "* is *,* from *") {
            # GTGN is +59,-31 from TB
            $c=($_.split(' ')[2]).split(',')
            $p1=$_.split(' ')[4]

            if (-not $opgaven.ContainsKey($Name)) {
                $onbekend++
            } else {
                $cn=$opgaven[$Name]
            }
            if (-not $opgaven.ContainsKey($p1)) {
                $onbekend++
            } else {
                $cp1=@([int]$opgaven[$p1][0], [int]$opgaven[$p1][1])
            }
            if ($onbekend -eq 1) {
                if (-not $opgaven.ContainsKey($Name)) {
                    $n0=$cp1[0]+[int]$c[0]
                    $n1=$cp1[1]+[int]$c[1]
                    $value=@($n0, $n1)
                    $calcname=$Name

                }
                if (-not $opgaven.ContainsKey($p1)) {
                    $calcname=$p1
                    $n0=$cn[0]-[int]$c[0]
                    $n1=$cn[1]-[int]$c[1]
                    $value=@($n0, $n1)
                }
            }

        } elseif ($_ -like "* is at *,*") {
            # JNQHWB is at 11532,13531
            if (-not $opgaven.ContainsKey($Name)) {
                $calcname=$Name
                $c=($_.split(' ')[3]).split(',')
                $value=@([int]$c[0],[int]$c[1])
            }
        } else {
            throw ("ONBEKEND : {0}" -f $_)
        }

        if ($null -ne $value) {
            if ($calcname -ne $name) {
                Write-Host("REVERSE {0,10}: ({1,6}, {2,6}) {3}" -f $calcname, $value[0], $value[1], $_)
            } else {
                Write-Host("        {0,10}: ({1,6}, {2,6}) {3}" -f $calcname, $value[0], $value[1], $_)
            }
            $opgaven[$calcname]=$value
            $berekend++
        } else {
            if (-not $opgaven.ContainsKey($Name)) {
                $overgeslagen++
            }
        }

    }
    Write-Host ("Berekend: {0}, Overgeslagen: {1}, Totaal: {2}" -f $berekend, $overgeslagen, $opgaven.Count)
    Start-sleep 0.1
} until ($opgaven.ContainsKey("SHOVEL") -and $opgaven.ContainsKey("X"))
Write-Host ("Antwoord 1: {0},{1}    (seconden: {2})" -f $opgaven["SHOVEL"][0],$opgaven["SHOVEL"][1],([DateTime]::Now - $start).TotalSeconds)
%