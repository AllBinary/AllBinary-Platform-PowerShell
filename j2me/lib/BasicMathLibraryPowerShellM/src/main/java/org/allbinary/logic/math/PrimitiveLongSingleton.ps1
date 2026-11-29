# Generated Code Do Not Modify
# package org.allbinary.logic.math

class PrimitiveLongSingleton : JObject {
    [object] $UNK = $null
    [object] $NUMBER_ARRAY = $null
    [object] $NUMBER_CHAR_ARRAY = $null
    [object] $NUMBER_CHAR_ARRAYS = $null
    [object] $ZERO = $null
    static [object] $instance = $null

    static PrimitiveLongSingleton() {
        [PrimitiveLongSingleton]::instance = [PrimitiveLongSingleton]::new().jinit_PrimitiveLongSingleton_0()
    }

    [void] initFields_PrimitiveLongSingleton() {
        $this.UNK = [int[]]@(85, 110, 107)
        $this.NUMBER_ARRAY = [sbyte[]]@(0, 1, 2, 3, 4, 5, 6, 7, 8, 9)
        $this.NUMBER_CHAR_ARRAY = [int[]]@(48, 49, 50, 51, 52, 53, 54, 55, 56, 57)
        $this.NUMBER_CHAR_ARRAYS = [object[]]@([int[]]@(48), [int[]]@(49), [int[]]@(50), [int[]]@(51), [int[]]@(52), [int[]]@(53), [int[]]@(54), [int[]]@(55), [int[]]@(56), [int[]]@(57))
        $this.ZERO = [int[]]@($this.NUMBER_CHAR_ARRAY[0])
    }

    [object] jinit_PrimitiveLongSingleton_0() {
        $this.jinit_JObject_0()
        $this.initFields_PrimitiveLongSingleton()
        return $this
    }
    static [object] getInstance_0() {
        return [PrimitiveLongSingleton]::instance
        return $null
    }
    [object] getNumberFromChar_1($numberAsChar) {
        $size = $this.NUMBER_CHAR_ARRAY.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            if (($this.NUMBER_CHAR_ARRAY[$index] -eq $numberAsChar)) {
                return $this.NUMBER_ARRAY[$index]
            }
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1([StringMaker]::new().jinit_StringMaker_0().append_1('numberAsChar was not in array: ').appendchar_1($numberAsChar).toString_0()))
        return $null
    }
}


