# Generated Code Do Not Modify
# package org.allbinary.logic.java.bool

class BooleanUtil : JObject {
    [object] $tsUtil = $null
    static [object] $instance = $null

    static BooleanUtil() {
        [BooleanUtil]::instance = [BooleanUtil]::new().jinit_BooleanUtil_0()
    }

    [void] initFields_BooleanUtil() {
        $this.tsUtil = [TsUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [BooleanUtil]::instance
        return $null
    }
    [object] jinit_BooleanUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_BooleanUtil()
        return $this
    }
    [object] getFromString_1($booleanString) {
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        $booleanFactory = [BooleanFactory]::getInstance_0()
        if ($stringValidationUtil.isEmpty_1($booleanString)) {
            return $false
        }
        $booleanStringLowerCase = $booleanString.toLowerCase_0()
        if (($this.tsUtil.compareTo_2($booleanStringLowerCase, $booleanFactory.TRUE_STRING) -eq 0)) {
            return $true
        } elseif (($this.tsUtil.compareTo_2($booleanStringLowerCase, $booleanFactory.FALSE_STRING) -eq 0)) {
            return $false
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Invalid booleanString - Must be true or false'))
        }
        return $null
    }
    [object] isStringBoolean_1($booleanString) {
        $booleanFactory = [BooleanFactory]::getInstance_0()
        $booleanStringLowerCase = $booleanString.toLowerCase_0()
        if ((([JR]::eq($booleanStringLowerCase.compareTo_1($booleanFactory.TRUE_STRING), 0)) -or ([JR]::eq($booleanStringLowerCase.compareTo_1($booleanFactory.FALSE_STRING), 0)))) {
            return $true
        }
        return $false
        return $null
    }
    [object] toStringFromBooleanArray_1($booleanArray) {
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        $size = $booleanArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $stringMaker.appendboolean_1($booleanArray[$index])
        }
        return $stringMaker.toString_0()
        return $null
    }
}


