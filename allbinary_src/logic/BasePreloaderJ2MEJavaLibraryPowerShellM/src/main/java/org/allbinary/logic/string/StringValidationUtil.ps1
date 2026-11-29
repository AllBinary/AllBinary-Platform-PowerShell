# Generated Code Do Not Modify
# package org.allbinary.logic.string

class StringValidationUtil : JObject {
    [object] $stringUtil = $null
    [object] $tsUtil = $null
    static [object] $instance = $null

    static StringValidationUtil() {
        [StringValidationUtil]::instance = [StringValidationUtil]::new().jinit_StringValidationUtil_0()
    }

    [void] initFields_StringValidationUtil() {
        $this.stringUtil = [StringUtil]::getInstance_0()
        $this.tsUtil = [TsUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [StringValidationUtil]::instance
        return $null
    }
    [object] jinit_StringValidationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_StringValidationUtil()
        return $this
    }
    [object] containsSpaces_1($value) {
        if (($value.indexOf_1(32) -ge 0)) {
            return $true
        }
        return $false
        return $null
    }
    [object] isNumber_1($value) {
        $numberOfDecimalPoints = 0
        $index = 0
        for (; ($index -lt $value.length_0()); $index++) {
            $digit = $value.charAt_1($index)
            if (((-not $this.isNumberFromChar_1($digit)) -and ($digit -ne 46))) {
                return $false
            }
            if (($digit -eq 46)) {
                $numberOfDecimalPoints++
                if (($numberOfDecimalPoints -gt 1)) {
                    return $false
                }
            }
        }
        return $true
        return $null
    }
    [object] isNumberFromChar_1($digit) {
        if ((((((((((($digit -ne 48) -and ($digit -ne 49)) -and ($digit -ne 50)) -and ($digit -ne 51)) -and ($digit -ne 52)) -and ($digit -ne 53)) -and ($digit -ne 54)) -and ($digit -ne 55)) -and ($digit -ne 56)) -and ($digit -ne 57))) {
            return $false
        }
        return $true
        return $null
    }
    [object] isValidRequired_3($value, $min, $max) {
        if ((($value.length_0() -lt $min) -or ($value.length_0() -gt $max))) {
            return $false
        }
        return $true
        return $null
    }
    [object] isValidRequiredNumber_3($value, $min, $max) {
        if ((($this.isEmpty_1($value) -or ($value.length_0() -lt $min)) -or ($value.length_0() -gt $max))) {
            return $false
        }
        if ((-not $this.isNumber_1($value))) {
            return $false
        }
        return $true
        return $null
    }
    [object] isValidNotRequired_3($value, $min, $max) {
        if (($value.length_0() -gt 0)) {
            if ((($value.length_0() -lt $min) -or ($value.length_0() -gt $max))) {
                return $false
            }
        }
        return $true
        return $null
    }
    [object] isValidNotRequiredNumber_3($value, $min, $max) {
        if (($value.length_0() -gt 0)) {
            if (((($this.tsUtil.compareTo_2($value, $this.stringUtil.NULL_STRING) -eq 0) -or ($value.length_0() -lt $min)) -or ($value.length_0() -gt $max))) {
                return $false
            }
            if ((-not $this.isNumber_1($value))) {
                return $false
            }
        }
        return $true
        return $null
    }
    [object] isEmpty_1($string) {
        if ((($this.tsUtil.compareTo_2($string, $this.stringUtil.NULL_STRING) -ne 0) -and ($this.tsUtil.compareTo_2($string, $this.stringUtil.EMPTY_STRING) -ne 0))) {
            return $false
        } else {
            return $true
        }
        return $null
    }
}


