clear
$input=Get-Content ./2026/puzzel3.txt

function Show-Vierkant {
    param(
        [int]$x1,[int]$y1,
        [int]$x2,[int]$y2,
        [int]$x3,[int]$y3,
        [int]$x4,[int]$y4,
        [int]$width,
        [int]$height
    )

    # de vier hoekpunten als "x,y" sleutels
    $corners = @{}
    $corners["$x1,$y1"] = 1
    $corners["$x2,$y2"] = 2
    $corners["$x3,$y3"] = 3
    $corners["$x4,$y4"] = 4

    # tekenvlak: minimaal het hele raster, uitgebreid als een hoek erbuiten valt
    $minx = ($x1,$x2,$x3,$x4,0 | Measure-Object -Minimum).Minimum
    $maxx = ($x1,$x2,$x3,$x4,($width-1) | Measure-Object -Maximum).Maximum
    $miny = ($y1,$y2,$y3,$y4,0 | Measure-Object -Minimum).Minimum
    $maxy = ($y1,$y2,$y3,$y4,($height-1) | Measure-Object -Maximum).Maximum

    for ($ry = $miny; $ry -le $maxy; $ry++) {
        $line = ''
        for ($rx = $minx; $rx -le $maxx; $rx++) {
            if ($corners.ContainsKey("$rx,$ry")) {
                $line += $corners["$rx,$ry"]
            } else {
                $line += '.'
            }
        }
        Write-Host $line
    }
    Write-Host ''
}



$matrix=@{}

$start=[DateTime]::Now

$y=0
$input | ForEach-Object {
    $row = $_.Trim()
    $maxwidth=$row.length
    if ($row -ne '' -and $row -like '*#*') {
        $matrix[$y] = @{}
        
        for($x=0;$x -lt $row.Length;$x++) {
            if ($row.Substring($x,1) -eq '#') {
                $matrix[$y][$x] = $true
            }
        }
    }
    $y++
}
$maxheight=$y

$count=0
#$matrix
$matrix.GetEnumerator()|sort-Object Name|ForEach-Object {
    $startrow=$_.Name
    $row=$_.value
    $row.GetEnumerator()|ForEach-Object {
        $startcol=$_.Name
        $row.GetEnumerator()|where-object {$_.name -gt $startcol}|ForEach-Object {
            $endcol=$_.Name
            #Write-Host ('{0}: {1},{2}' -f $startrow,$startcol,$endcol)
            if ($matrix.ContainsKey($startrow+$endcol-$startcol) -and $matrix[$startrow+$endcol-$startcol].ContainsKey($startcol) -and $matrix[$startrow+$endcol-$startcol].ContainsKey($endcol)) {
#                Write-Host ('({0},{1})-({2},{3})' -f $startrow,$startcol,($startrow+$endcol-$startcol),$endcol)
                $count++
            }

        }
    }
}

Write-Host "Antwoord 1: $count    (seconden: $((([DateTime]::Now - $start).TotalSeconds)))"
$count=0


$start=[DateTime]::Now
#$matrix
$matrix.GetEnumerator()|sort-Object Name|ForEach-Object {
    $startrow=$_.Name
    $row=$_.value
    $row.GetEnumerator()|sort-Object Name|ForEach-Object {
        $startcol=$_.Name

#       $startrow=6
#        $startcol=0

#        Write-Host ('Startpunt ; {0},{1}' -f $startcol,$startrow)
        for($lx=$startcol+1;$lx -lt $maxwidth;$lx++) {
            $dx=$lx-$startcol
            for($dy=-$dx+1;$dy -le $dx;$dy++) {
                #Write-Host ('Test {0},{1}' -f $dx,$dy)
                if($matrix.ContainsKey($startrow+$dy) -and $matrix[$startrow+$dy].ContainsKey($startcol+$dx)) {
                    $p2x=$startcol+$dx;
                    $p2y=$startrow+$dy;

                    if ($dy -ge 0) {
                        $p3x=$startcol+$dx-$dy;
                        $p3y=$startrow+$dx+$dy;

                        $p4x=$startcol-$dy;
                        $p4y=$startrow+$dx;
                    } else {
                        $p3x=$startcol+$dx+$dy;
                        $p3y=$startrow+$dy-$dx;

                        $p4x=$startcol+$dy;
                        $p4y=$startrow-$dx;
                    }

                    if ($p2x -lt 0 -or $p2x -ge $maxwidth -or $p2y -lt 0 -or $p2y -ge $maxheight) {
                        continue
                    }
                    if ($p3x -lt 0 -or $p3x -ge $maxwidth -or $p3y -lt 0 -or $p3y -ge $maxheight) {
                        continue
                    }
                    if ($p4x -lt 0 -or $p4x -ge $maxwidth -or $p4y -lt 0 -or $p4y -ge $maxheight) {
                        continue
                    }
                    if ($matrix.ContainsKey($p3y) -and $matrix[$p3y].ContainsKey($p3x) -and 
                        $matrix.ContainsKey($p4y) -and $matrix[$p4y].ContainsKey($p4x)) {
                        $count++
#                        Write-Host ('({0},{1})-({2},{3})' -f $startrow,$startcol,$p2x,$p2y)

                        #Show-Vierkant $startcol $startrow $p2x $p2y $p3x $p3y $p4x $p4y $maxwidth $maxheight
                    }


                }
            }
        }
    }
}
Write-Host "Antwoord 2: $count    (seconden: $((([DateTime]::Now - $start).TotalSeconds)))"
