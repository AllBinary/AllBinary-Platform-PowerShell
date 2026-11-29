# Generated Code Do Not Modify
# package org.allbinary.logic.math

class PrimitiveLongUtil : JObject {
    [object] $logUtil = $null
    [object] $powerOfTen = 0
    [object] $maxValue = 0
    [object] $maxDigits = 0
    [object] $charArray = $null
    [object] $currentTotalDigits = 0
    [object] $primitiveLongSingleton = $null

    [void] initFields_PrimitiveLongUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.primitiveLongSingleton = [PrimitiveLongSingleton]::getInstance_0()
    }
    static [object] createPowerOfTen_1($powerOfTen_l) {
        $primitiveLongUtil = [PrimitiveLongUtil]::new().jinit_PrimitiveLongUtil_2($powerOfTen_l, [NullUtil]::getInstance_0().NULL_OBJECT)
        if ((($powerOfTen_l % 10) -ne 0)) {
            $logUtil_l = [LogUtil]::getInstance_0()
            $commonStrings = [CommonStrings]::getInstance_0()
            $logUtil_l.put_4($commonStrings.EXCEPTION, $primitiveLongUtil, $commonStrings.CONSTRUCTOR, [Exception]::new().jinit_Exception_1('Max must be power of 10'))
        }
        return $primitiveLongUtil
        return $null
    }
    [object] jinit_PrimitiveLongUtil_2($powerOfTen_l, $unused) {
        $this.jinit_JObject_0()
        $this.initFields_PrimitiveLongUtil()
        $this.maxDigits = [MathUtil]::getInstance_0().getTotalDigits_1($powerOfTen_l)
        $this.powerOfTen = $powerOfTen_l
        $this.maxValue = [JR]::i32(([JR]::imul($powerOfTen_l, 10)) - 1)
        $this.charArray = [int[]]::new($this.maxDigits)
        return $this
    }
    [object] getCharArray_1($value) {
        if (($value -lt 10)) {
            $this.setCurrentTotalDigits_1(1)
            return $this.primitiveLongSingleton.NUMBER_CHAR_ARRAYS[$value]
        }
        if (($value -gt $this.maxValue)) {
            $this.setCurrentTotalDigits_1(3)
            return $this.primitiveLongSingleton.UNK
        }
        $index = 0
        $div = $this.powerOfTen
        $lastValue = 0
        while (($div -ge 1)) {
            $digit = [JR]::idiv(([JR]::i32($value - $lastValue)), $div)
            if ((($digit -ge 0) -and ($digit -lt 10))) {
                if ((($digit -eq 0) -and ($index -eq 0))) {
                } else {
                    $this.charArray[($index++)] = $this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[$digit]
                }
                $lastValue = [JR]::i32($lastValue + [JR]::imul($digit, $div))
            }
            $div = [JR]::idiv($div, 10)
        }
        $this.setCurrentTotalDigits_1($index)
        return $this.charArray
        return $null
    }
    [void] setCurrentTotalDigits_1($currentTotalDigits_l) {
        $this.currentTotalDigits = $currentTotalDigits_l
    }
    [object] getCurrentTotalDigits_0() {
        return $this.currentTotalDigits
        return $null
    }
    [object] getMaxDigits_0() {
        return $this.maxDigits
        return $null
    }
}


