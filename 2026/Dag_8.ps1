clear
$Seed="cthspkfg"
$PasswordStart=1402 #+100000000000000
$Passwordlength=16

#abcdeacbedc
#   ^^^^    vvvv
#abcdeacbedccaed
$n=0
do {
    $n++
    $copyEnd=$n

    $copy=$seed.substring($copyEnd-1,$copyEnd)

    for($j=0;$j -lt $copyEnd;$j++) {
        $letter=$copy.substring($copy.Length-$j-1,1)
        $seed+=$letter
    }
} while ($seed.Length -lt $Passwordlength+$PasswordStart)
$seed.Substring($PasswordStart-1,$Passwordlength)