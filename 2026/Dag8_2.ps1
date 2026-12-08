$seed="abcde"
$PasswordStart=60
$Passwordlength=8

$Seed="cthspkfg"
$PasswordStart=1402+100000000000000
$Passwordlength=16

function Letter {
    param ($pos)

    if ($pos -le $seed.Length) {
        return $seed[$pos-1]
    }
    #    Write-Host ("Opzoeken {0}e letter" -f $pos)
    $blok=[math]::Truncate((-1 + [math]::Sqrt(8*($pos-1)-8*$seed.Length+1)) / 2)+1

    $startblok=$blok*($blok - 1) / 2 + $seed.Length
    $Letterposinblok=$pos-$startblok
#    Write-Host ("Zit in blok {0} op plek {1}" -f $blok, $Letterposinblok)

    #Letter komt vanaf
#    $DoelStart=(($blok-1)*$blok / 2 + $seed.Length)+1
#    $DoelEind=(($blok-1)*$blok / 2 + $seed.Length + $blok)
#    $BronStart=$blok
    $BronEind=($blok-1)*2+1

#    $LetterDoel=$Doelstart-$Letterposinblok
    $letterBron=$Broneind-$Letterposinblok+1

    #Write-Host ("Letter {0} staat op plek {1} in zijn blok ({2}), maar komt vanaf plek {3}" -f $pos, $Letterposinblok, $blok, $LetterBron)

    if ($Letterbron -le $seed.Length) {
        return $seed[$LetterBron-1]
    } else {
        return (Letter $letterBron)
    }

    #Write-Host ("Blok {0} loopt vanaf {2} tot {1} en komt van {3} tot {4}" -f $blok, $DoelStart, $DoelEind, $BronStart, $BronEind )
}

#for($blok=0;$blok -lt 11;$blok++) {
#    $DoelStart=($blok*($blok + 1) / 2 + $seed.Length)+1
#    $DoelEind=($blok*($blok + 1) / 2 + $seed.Length + $blok)+1
#    $BronStart=$blok+1
#    $BronEind=$blok*2+1
#    Write-Host ("Blok {0} loopt vanaf {2} tot {1} en komt van {3} tot {4}" -f ($blok+1), $DoelStart, $DoelEind, $BronStart, $)
#}

function getPassword($start, $length)
{
    $password=""
    for($i=0;$i -lt $length;$i++) {
        $password+=Letter -pos ($start+$i)
    }
    return $password
}

$start=[Datetime]::Now
$pass=getPassword 1402 $Passwordlength
Write-Host ("Antwoord 1: {0}    (seconden: {1})" -f $pass,([DateTime]::Now - $start).TotalSeconds)

$start=[Datetime]::Now
$pass=getPassword (1402+100000000000000) $Passwordlength
Write-Host ("Antwoord 2: {0}    (seconden: {1})" -f $pass,([DateTime]::Now - $start).TotalSeconds)

