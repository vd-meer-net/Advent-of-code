clear
$invoer="[oct] [*5] [bksp] [1->9] [6] [*7] [0->7] [/3] [1]"

$invoer=$invoer -split (' ')

$nrbuttons=$invoer.count

$combinaties=($nrbuttons+1)*($nrbuttons+1)*($nrbuttons+1)

function verwerkbutton  {
    param(
        [string]$button, 
        [int]$value
    )
    # Implementation for processing each button
    if ($button -eq "") {
        return $value
    }

    try {
        $text=$button.substring(1, $button.length - 2)

        if ($text.startswith('*')) {
            $value2 = $value * [Convert]::ToInt32($text.substring(1).ToString())
        } elseif ($text.startswith('/')) {
            $value2 = [math]::truncate($value / [Convert]::ToInt32($text.substring(1).ToString()))
        } elseif ($text.contains("->")) {
            $split=$text.split("->")
            $value2 = [Convert]::ToInt32([Convert]::ToString($value).replace($split[0], $split[1]))
        } elseif ($text -eq "oct") {
            $value2 = [Convert]::ToInt32([Convert]::ToString($value.ToString(), 8))
        } elseif ($text -eq "bksp") {
            $value2 = [Math]::Floor($value / 10)
        } else {
            $value2 = $value * 10 + [Convert]::ToInt32($text)
        }
    }
    catch {
        Write-Error "Error occurred while processing button: $button"
        Write-Host ('{0,6} {1,6}' -f $value, $button)
        Write-Debug ('{0,6} {1,6} {2,6}' -f $value, $button, $value2)
        $value2 = $value
        throw "eind"
    }


    # Do something with $text and $value
    if ($value2 -gt 9999) {
        return $value;
    }
    return [int]$value2
}

$found=@{}
$sum=0
$ronde=0

$foundlastround=@()
$foundlastround+=0

$found[0]=''
$start=[DateTime]::Now

while ($foundlastround.count -ne 0) {
    $todo=$foundlastround
    $foundlastround=@()
    $ronde++

    $todo|ForEach-Object {
        $startvalue=$_

        $invoer|ForEach-Object {
            $result=verwerkbutton -button $_ -value $startvalue

            if (-not $found.ContainsKey($result)) {
                $found[$result]=("{0}{1}"-f $found[$startvalue],$_)
                $foundlastround+=$result
                $sum+=$result
            }

        }
    }
    Write-Host ('Round: {0,6} Gevonden:{1,6} Totaal:{2,9}' -f $ronde, $foundlastround.count, $sum)
}
Write-Host "Antwoord 2: $sum    (seconden: $((([DateTime]::Now - $start).TotalSeconds)))"

