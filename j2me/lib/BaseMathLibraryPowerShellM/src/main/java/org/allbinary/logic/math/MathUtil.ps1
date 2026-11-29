# Generated Code Do Not Modify
# package org.allbinary.logic.math

class MathUtil : JObject {
    [object] $ACCURACY = 0
    static [object] $instance = $null

    static MathUtil() {
        [MathUtil]::instance = [MathUtil]::new().jinit_MathUtil_0()
    }

    [void] initFields_MathUtil() {
        $this.ACCURACY = 100
    }

    [object] jinit_MathUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_MathUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [MathUtil]::instance
        return $null
    }
    [object] getTotalDigits_1($digits) {
        $total = 0
        while (($digits -gt 0)) {
            $digits = [JR]::idiv($digits, 10)
            $total++
        }
        return $total
        return $null
    }
    [object] sqrt_1($value) {
        if (($value -le 1)) {
            return $value
        }
        $accumulated = ([int]$value -shr 1)
        $result = ([int]([JR]::i32($accumulated + ([JR]::idiv($value, $accumulated)))) -shr 1)
        do {
            $accumulated = $result
            $result = ([int]([JR]::i32($accumulated + ([JR]::idiv($value, $accumulated)))) -shr 1)
        } while (($accumulated -gt $result))
        return $accumulated
        return $null
    }
    [object] sqrtd_1($x) {
        if (($x -eq 0)) {
            return [double]([JR]::f32(0.0))
        }
        if (($x -lt 0)) {
            return [double]((-[JR]::f32(1.0)))
        }
        $result = [double]($x)
        $index = 0
        for (; ($index -lt $this.ACCURACY); $index++) {
            $result = ((($result + (([double]($x) / $result)))) / 2.0)
        }
        return $result
        return $null
    }
    [object] abs_1($value) {
        return $(if ((($value -lt 0))) { ,([JR]::i32(-$value)) } else { ,($value) })
        return $null
    }
    [object] abslong_1($value) {
        return $(if ((($value -lt 0L))) { ,((-$value)) } else { ,($value) })
        return $null
    }
    [object] min_2($value, $value2) {
        return $(if ((($value -le $value2))) { ,($value) } else { ,($value2) })
        return $null
    }
    [object] max_2($value, $value2) {
        return $(if ((($value -ge $value2))) { ,($value) } else { ,($value2) })
        return $null
    }
}


