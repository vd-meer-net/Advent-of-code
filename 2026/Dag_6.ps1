clear
$invoer=Get-Content ./2026/puzzel6.txt

$Start=[DateTime]::Now

#region Inlezen en opschonen lijst
$nodes=@{}
$invoer|ForEach-Object {
    $regel=$_
    $node=[int]$regel.split('-')[0]

    if ($nodes[$node] -eq $null) {
        $nodes[$node]=@{'buren'=@()}
    }

    $neighbours=($regel.split('-')[1]).Split(',')

    $neighbours|ForEach-Object {
        $neighbour=[int]$_
        if ($neighbour -ne $node) {
            if ($nodes[$node]['buren'] -notcontains $neighbour) {
                $nodes[$node]['buren']+=$neighbour
            }
            if ($nodes[$neighbour] -eq $null) {
                $nodes[$neighbour]=@{'buren'=@($node)}
            } elseif ($nodes[$neighbour]['buren'] -notcontains $node) {
                $nodes[$neighbour]['buren']+=$node
            }
        }
    }
}
# endregion

$n=$nodes.Count
$m=0
$hoeken=@()
$zijkanten=@()
$midden=@()

$nodes.getenumerator()|ForEach-Object {
    $burencount=($_.value)['buren'].Count
    $m+=$burencount

    if ($burencount -eq 2) {
        $hoeken+=$_
    } elseif ($burencount -eq 3) {
        $zijkanten+=$_
    } else {
        $midden+=$_
    }
}

write-host ('Aantal knopen: {0}' -f $n)
write-host ('Aantal verbindingen: {0}' -f $m)


write-host ('Aantal hoeken: {0}' -f $hoeken.Count)
write-host ('Aantal zijkanten: {0}' -f $zijkanten.Count)
write-host ('Aantal middenpunten: {0}' -f $midden.Count)

$matrix=@{}
for($i=0;$i -lt 41;$i++) {
    $matrix[$i]=@{}
}

for($y=0;$y -lt 41;$y++) {
    for($x=0;$x -lt 41;$x++) {
        if ($x -eq 0 -and $y -eq 0) {
            $newid=$hoeken[0].Name
        } else{ 
            if ((0, 40) -contains $y -and (0, 40) -contains $x) {
                $neighbourcount=2
            } elseif ($y -eq 0 -or $x -eq 0 -or $x -eq 40 -or $y -eq 40) {
                $neighbourcount=3
            } else {
                $neighbourcount=4
            }
            if ($y -eq 0) {
                $refid=$matrix[$x-1][$y]
            } else {
                $refid=$matrix[$x][$y-1]
            }
            $newid=$nodes.GetEnumerator()|Where-Object {$_.value['buren'].Count -eq $neighbourcount -and $_.value['buren'].contains($refid) -and $null -eq $_.value['matrixRij']}|Select-Object -First 1|Select-Object -ExpandProperty Name
        }


        $matrix[$x][$y]=$newid
        $nodes[$newid]['matrixRij']=$y
        $nodes[$newid]['matrixKolom']=$x

        if ($x -eq 20 -and $y -eq 20) {
            Write-Host "Antwoord 1: $newid    (seconden: $((([DateTime]::Now - $start).TotalSeconds)))"
        }
    }
}


# Huidige punten
$p1x=$nodes[1]['matrixKolom'];  $p1y=$nodes[1]['matrixRij']
$p2x=$nodes[2]['matrixKolom']; $p2y=$nodes[2]['matrixRij']
#$p3x=$nodes[3]['matrixKolom']; $p3y=$nodes[3]['matrixRij']

$p4x=$nodes[2026]['matrixKolom']; $p4y=$nodes[2026]['matrixRij']

# Nieuwe punten
$n1x=47; $n1y=30
$n2x=29; $n2y=59
#$n3x=56; $n3y=35

# Vector p1->p2 (oud) en n1->n2 (nieuw)
$vx = $p2x - $p1x;  $vy = $p2y - $p1y
$wx = $n2x - $n1x;  $wy = $n2y - $n1y

# Draaihoek
$cross = $vx*$wy - $vy*$wx
$dot   = $vx*$wx + $vy*$wy
$theta = [Math]::Atan2($cross, $dot)
$c = [Math]::Cos($theta)
$s = [Math]::Sin($theta)

# Punt 4: roteren rond p1 en verschuiven naar n1
$dx = $p4x - $p1x
$dy = $p4y - $p1y
$n4x = $c*$dx - $s*$dy + $n1x
$n4y = $s*$dx + $c*$dy + $n1y

Write-Host "Antwoord 2: ($([Math]::Round($n4x,3)), $([Math]::Round($n4y,3)))    (seconden: $((([DateTime]::Now - $start).TotalSeconds)))"
