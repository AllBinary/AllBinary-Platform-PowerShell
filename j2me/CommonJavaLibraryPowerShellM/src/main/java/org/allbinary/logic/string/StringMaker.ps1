# Generated Code Do Not Modify
# package org.allbinary.logic.string

class StringMaker : JObject {
    [object] $charArray = $null
    [object] $currentLength = 0

    [void] initFields_StringMaker() {
    }
    [object] jinit_StringMaker_0() {
        $this.jinit_JObject_0()
        $this.initFields_StringMaker()
        $this.charArray = [int[]]::new(20)
        return $this
    }
    [object] append_1($string) {
        $stringLength = $string.length_0()
        $this.ensureCapacity_1([JR]::i32($this.currentLength + $stringLength))
        $string.getChars_4(0, $stringLength, $this.charArray, $this.currentLength)
        $this.currentLength = [JR]::i32($this.currentLength + $stringLength)
        return $this
        return $null
    }
    [object] appendchar_1($c) {
        $this.ensureCapacity_1([JR]::i32($this.currentLength + 1))
        $this.charArray[($this.currentLength++)] = $c
        return $this
        return $null
    }
    [object] appendCharArray_3($charArray_l, $start, $end) {
        $this.ensureCapacity_1([JR]::i32($this.currentLength + ([JR]::i32($end - $start))))
        $index = $start
        for (; ($index -lt $end); $index++) {
            $this.charArray[($this.currentLength++)] = $charArray_l[$index]
        }
        return $this
        return $null
    }
    [object] appendbyte_1($b) {
        $this.append_1([JInteger]::toString_1($b))
        return $this
        return $null
    }
    [object] appendshort_1($b) {
        $this.append_1([JInteger]::toString_1($b))
        return $this
        return $null
    }
    [object] appendint_1($i) {
        $this.append_1([JInteger]::toString_1($i))
        return $this
        return $null
    }
    [object] appendlong_1($l) {
        $this.append_1([JLong]::toString_1($l))
        return $this
        return $null
    }
    [object] appendfloat_1($f) {
        $this.append_1([JFloat]::toString_1($f))
        return $this
        return $null
    }
    [object] appendboolean_1($bool) {
        if ($bool) {
            $this.ensureCapacity_1([JR]::i32($this.currentLength + 4))
            $this.charArray[($this.currentLength++)] = 116
            $this.charArray[($this.currentLength++)] = 114
            $this.charArray[($this.currentLength++)] = 117
            $this.charArray[($this.currentLength++)] = 101
        } else {
            $this.ensureCapacity_1([JR]::i32($this.currentLength + 5))
            $this.charArray[($this.currentLength++)] = 102
            $this.charArray[($this.currentLength++)] = 97
            $this.charArray[($this.currentLength++)] = 108
            $this.charArray[($this.currentLength++)] = 115
            $this.charArray[($this.currentLength++)] = 101
        }
        return $this
        return $null
    }
    [void] ensureCapacity_1($minSize) {
        $oldCapacity = $this.charArray.Length
        if (($minSize -gt $oldCapacity)) {
            $newCapacity = [JR]::imul($oldCapacity, 3)
            if (($newCapacity -lt $minSize)) {
                $newCapacity = $minSize
            }
            $copy = [int[]]::new($newCapacity)
            $min = $this.min_2($this.charArray.Length, $newCapacity)
            [JSystem]::arraycopy_5($this.charArray, 0, $copy, 0, $min)
            $this.charArray = $copy
        }
    }
    [object] min_2($value, $value2) {
        return $(if ((($value -le $value2))) { ,($value) } else { ,($value2) })
        return $null
    }
    [object] delete_2($start, $end) {
        $this.currentLength = [JR]::i32($this.currentLength - ([JR]::i32($end - $start)))
        return $this
        return $null
    }
    [object] length_0() {
        return $this.currentLength
        return $null
    }
    [object] toString_0() {
        return [JString]::newString_3($this.charArray, 0, $this.currentLength)
        return $null
    }
}


