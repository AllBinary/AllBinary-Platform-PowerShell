# Generated Code Do Not Modify
# package org.allbinary.util

class ArrayUtil : JObject {
    [object] $mathUtil = $null
    static [object] $instance = $null

    static ArrayUtil() {
        [ArrayUtil]::instance = [ArrayUtil]::new().jinit_ArrayUtil_0()
    }

    [void] initFields_ArrayUtil() {
        $this.mathUtil = [MathUtil]::getInstance_0()
    }

    [object] jinit_ArrayUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ArrayUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [ArrayUtil]::instance
        return $null
    }
    [object] copyOf_2($original, $newLength) {
        return $this.copyOfType_3($original, $newLength, [JR]::getClass($original))
        return $null
    }
    [object] copyOfType_3($original, $newLength, $newType) {
        $copy = [object[]]::new($newLength)
        [JSystem]::arraycopy_5($original, 0, $copy, 0, $this.mathUtil.min_2($original.Length, $newLength))
        return $copy
        return $null
    }
    [object] copyOfbyte_2($original, $newLength) {
        $copy = [sbyte[]]::new($newLength)
        [JSystem]::arraycopy_5($original, 0, $copy, 0, $this.mathUtil.min_2($original.Length, $newLength))
        return $copy
        return $null
    }
    [object] copyOfshort_2($original, $newLength) {
        $copy = [int16[]]::new($newLength)
        [JSystem]::arraycopy_5($original, 0, $copy, 0, $this.mathUtil.min_2($original.Length, $newLength))
        return $copy
        return $null
    }
    [object] copyOfint_2($original, $newLength) {
        $copy = [int[]]::new($newLength)
        [JSystem]::arraycopy_5($original, 0, $copy, 0, $this.mathUtil.min_2($original.Length, $newLength))
        return $copy
        return $null
    }
    [object] copyOflong_2($original, $newLength) {
        $copy = [long[]]::new($newLength)
        [JSystem]::arraycopy_5($original, 0, $copy, 0, $this.mathUtil.min_2($original.Length, $newLength))
        return $copy
        return $null
    }
    [object] copyOfchar_2($original, $newLength) {
        $copy = [int[]]::new($newLength)
        [JSystem]::arraycopy_5($original, 0, $copy, 0, $this.mathUtil.min_2($original.Length, $newLength))
        return $copy
        return $null
    }
    [object] copyOffloat_2($original, $newLength) {
        $copy = [double[]]::new($newLength)
        [JSystem]::arraycopy_5($original, 0, $copy, 0, $this.mathUtil.min_2($original.Length, $newLength))
        return $copy
        return $null
    }
    [object] copyOfdouble_2($original, $newLength) {
        $copy = [double[]]::new($newLength)
        [JSystem]::arraycopy_5($original, 0, $copy, 0, $this.mathUtil.min_2($original.Length, $newLength))
        return $copy
        return $null
    }
    [object] copyOfboolean_2($original, $newLength) {
        $copy = [bool[]]::new($newLength)
        [JSystem]::arraycopy_5($original, 0, $copy, 0, $this.mathUtil.min_2($original.Length, $newLength))
        return $copy
        return $null
    }
    [void] reverse_1($intArray) {
        $length = [JR]::i32($intArray.Length - 1)
        $temp = 0
        $size = [JR]::idiv($length, 2)
        $index = 0
        for (; ($index -le $size); $index++) {
            $temp = $intArray[$index]
            $intArray[$index] = $intArray[[JR]::i32($length - $index)]
            $intArray[[JR]::i32($length - $index)] = $temp
        }
    }
    [void] flip_3($intArray, $width, $height) {
        $length = [JR]::i32($height - 1)
        $temp = 0
        $index = 0
        $rowIndex = 0
        $y = 0
        for (; ($y -le [JR]::idiv($length, 2)); $y++) {
            $x = 0
            for (; ($x -lt $width); $x++) {
                $rowIndex = ([JR]::imul(([JR]::i32($length - $y)), $width))
                $index = [JR]::i32($x + ([JR]::imul($y, $width)))
                $temp = $intArray[$index]
                $intArray[$index] = $intArray[[JR]::i32($rowIndex + $x)]
                $intArray[[JR]::i32($rowIndex + $x)] = $temp
            }
        }
    }
    [object] toStringFromTwoDimensionaArray_1($twoDimensionalIntArray) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $commonSeps = [CommonSeps]::getInstance_0()
        $endIndex = $twoDimensionalIntArray.Length
        $endIndex2 = $twoDimensionalIntArray[0].Length
        $index = 0
        for (; ($index -lt $endIndex); $index++) {
            $stringBuffer.append_1($commonSeps.BRACE_OPEN)
            $index2 = 0
            for (; ($index2 -lt $endIndex2); $index2++) {
                $stringBuffer.appendint_1([JR]::d2i($twoDimensionalIntArray[$index][$index2]))
                $stringBuffer.append_1($commonSeps.COMMA_SEP)
            }
            $stringBuffer.append_1($commonSeps.BRACE_CLOSE)
            $stringBuffer.append_1($commonSeps.NEW_LINE)
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [object] toStringFromObjectArray_1($objectArray) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $commonSeps = [CommonSeps]::getInstance_0()
        $index = 0
        for (; ($index -lt $objectArray.Length); $index++) {
            $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($objectArray[$index]))
            $stringBuffer.append_1($commonSeps.COMMA_SEP)
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [object] toStringFromByteArray_1($byteArray) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $commonSeps = [CommonSeps]::getInstance_0()
        $index = 0
        for (; ($index -lt $byteArray.Length); $index++) {
            $stringBuffer.appendbyte_1($byteArray[$index])
            $stringBuffer.append_1($commonSeps.COMMA_SEP)
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


