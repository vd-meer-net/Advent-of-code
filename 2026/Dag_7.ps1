clear
$invoer=Get-Content ./2026/puzzel7.txt

$Start=[DateTime]::Now

$opgaven=@{}

$invoer|ForEach-Object {
    if ($_ -like "*is between*") {
        # DCVWB is between MDC and JGNF

        $Name=$_.split(' ')[0]
        $calc='between'
        $c=$null
        $p1=$_.split(' ')[3]
        $p2=$_.split(' ')[5]
    } elseif ($_ -like "* is *,* from *") {
        # GTGN is +59,-31 from TB
        $Name=$_.split(' ')[0]
        $calc='move'
        $c=($_.split(' ')[2]).split(',')
        $p1=$_.split(' ')[4]
        $p2=$null
    } elseif ($_ -like "* is at *,*") {
        # JNQHWB is at 11532,13531
        $Name=$_.split(' ')[0]
        $calc='at'
        $c=($_.split(' ')[3]).split(',')
        $p1=$null
        $p2=$null
    } else {
        throw ("ONBEKEND : {0}" -f $_)
    }

    if ($null -eq $opgaven[$Name]) {
        $opgaven[$Name]=@{
            'name' = $Name
            'calc' = $calc
            'txt' = $_
            'x' = $null
            'y' = $null
            'coor' = @()
            'need' = @()
            'dep' = @()
        }
    }

    $opgaven[$Name]['calc'] = $calc
    $opgaven[$Name]['txt'] = $_
    if ($null -ne $c) {
        $opgaven[$Name]['coor'] += $c
    }
    if ($null -ne $p1) {
        $opgaven[$Name]['need'] += $p1
    }
    if ($null -ne $p2) {
        $opgaven[$Name]['need'] += $p2
    }

    $opgaven[$Name]['need']|ForEach-Object {
        if (-not $opgaven.ContainsKey($_)) {
            $opgaven[$_]=@{
                'name' = $_
                'calc' = 'dependency'
                'txt' = $_
                'x' = $null
                'y' = $null
                'coor' = @()
                'dep' = @($Name)
                'need' = @()
            }
        } else {
            $opgaven[$_]['dep'] += $Name
        }
    }
}

$ronde=0



do {
    $ronde++
    $Bekend=$opgaven.GetEnumerator()|Where-Object {$_.value['x'] -ne $null}|Measure-Object
    Write-Host ('Ronde {0}, bekend: {1}' -f $ronde, $Bekend.Count)

    $berekend=0
    $var_onbekend=@{1=0;2=0}

    $opgaven.GetEnumerator()|Where-Object {$_.value['x'] -eq $null -and $_.value['calc'] -ne 'dependency'}|ForEach-Object {
        $Name=$_.Name
        $bekeken++
        $onbekend=0

        $opgaven[$_.Name]['need']|ForEach-Object {
            if ($null -eq $opgaven[$_]['x']) {
                $onbekend++
            } 
        }

        if ($onbekend -eq 0) {
            Write-Host "Berekend: $Name"
            $berekend++
            if ($opgaven[$Name]['calc'] -eq 'between') {
                $p1=$opgaven[$Name]['need'][0]
                $p2=$opgaven[$Name]['need'][1]
                $opgaven[$Name]['x'] = [int](($opgaven[$p1]['x'] + $opgaven[$p2]['x'])/2)
                $opgaven[$Name]['y'] = [int](($opgaven[$p1]['y'] + $opgaven[$p2]['y'])/2)
            } elseif ($opgaven[$Name]['calc'] -eq 'move') {
                $p1=$opgaven[$Name]['need'][0]
                $c=$opgaven[$Name]['coor']
                $opgaven[$Name]['x'] = [int]($opgaven[$p1]['x'] +[int]$c[0])
                $opgaven[$Name]['y'] = [int]($opgaven[$p1]['y'] +[int]$c[1])
            } elseif ($opgaven[$Name]['calc'] -eq 'at') {
                $c=$opgaven[$Name]['coor']
                $opgaven[$Name]['x'] = [int]$c[0]
                $opgaven[$Name]['y'] = [int]$c[1]
            } else {
                Throw "ONBEKEND CALC : {0}" -f $opgaven[$Name]['calc']
            }
        } else {
            $var_onbekend[$onbekend]++
        }
    }
    Write-Host ('Berekend: {0} van {1}' -f $berekend, $bekeken)
    $var_onbekend
} until ($berekend -eq 0)

Write-Host ("Antwoord 1: {0},{1}    (seconden: {2})" -f $opgaven["SHOVEL"]["x"],$opgaven["SHOVEL"]["y"],([DateTime]::Now - $start).TotalSeconds)
