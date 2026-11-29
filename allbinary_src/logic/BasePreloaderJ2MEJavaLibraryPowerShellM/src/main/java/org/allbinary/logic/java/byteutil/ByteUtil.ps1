# Generated Code Do Not Modify
# package org.allbinary.logic.java.byteutil

class ByteUtil : JObject {
    static [object] $instance = $null

    static ByteUtil() {
        [ByteUtil]::instance = [ByteUtil]::new().jinit_ByteUtil_0()
    }

    [void] initFields_ByteUtil() {
    }
    static [object] getInstance_0() {
        return [ByteUtil]::instance
        return $null
    }
    [object] jinit_ByteUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ByteUtil()
        return $this
    }
    [object] xor_2($array, $mask) {
        $bytes = [sbyte[]]::new($array.Length)
        $size = $array.Length
        $index = 0
        $currentByte = 0
        while (($index -lt $size)) {
            $currentByte = $array[$index]
            $bytes[$index] = [JR]::i8((($currentByte -bxor $mask)))
            $index++
        }
        return $bytes
        return $null
    }
    [object] not_1($array) {
        $bytes = [sbyte[]]::new($array.Length)
        $size = $array.Length
        $index = 0
        while (($index -lt $size)) {
            $bytes[$index] = [JR]::i8((-bnot $array[$index]))
            $index++
        }
        return $bytes
        return $null
    }
    [object] xorByte_2($array, $index) {
        $mask = 0
        if (($index -eq 0)) {
            $mask = 1
        }
        if (($index -eq 1)) {
            $mask = 2
        }
        if (($index -eq 2)) {
            $mask = 4
        }
        if (($index -eq 3)) {
            $mask = 8
        }
        if (($index -eq 4)) {
            $mask = 16
        }
        if (($index -eq 5)) {
            $mask = 32
        }
        if (($index -eq 6)) {
            $mask = 64
        }
        if (($index -eq 7)) {
            $mask = [JR]::i8([JR]::i32(-127))
        }
        return $this.xor_2($array, $mask)
        return $null
    }
    [object] compare_2($newByteArray, $oldByteArray) {
        if (($newByteArray.Length -ne $oldByteArray.Length)) {
            return $false
        } else {
        }
        $size = $newByteArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            if (($newByteArray[$index] -ne $oldByteArray[$index])) {
                return $false
            }
        }
        return $true
        return $null
    }
    [object] compareWithStats_4($newByteArray, $newSize, $oldByteArray, $stats) {
        if (($newSize -ne $oldByteArray.Length)) {
            $stats[0] = [JR]::i32(-1)
            $stats[2] = $newSize
            $stats[3] = $oldByteArray.Length
            return $false
        } else {
            $stats[0] = $newSize
        }
        $stats[1] = 0
        $size = $newSize
        $index = 0
        for (; ($index -lt $size); $index++) {
            if (($newByteArray[$index] -ne $oldByteArray[$index])) {
                return $false
            }
            $stats[1]++
        }
        return $true
        return $null
    }
}


