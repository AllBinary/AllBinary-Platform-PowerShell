# Generated Code Do Not Modify
# package org.allbinary.logic.java.array

class IntArrayUtil : JObject {

    [void] initFields_IntArrayUtil() {
    }
    [object] jinit_IntArrayUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_IntArrayUtil()
        return $this
    }
    static [object] toString_1([array]$array) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $index = 0
        for (; ($index -lt $array.Length); $index++) {
            $stringBuffer.appendint_1($array[$index])
            if (($index -lt $array.Length)) {
                $stringBuffer.append_1(', ')
            }
        }
        return $stringBuffer.toString_0()
        return $null
    }
    static [object] toString_1([array]$array) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $index = 0
        for (; ($index -lt $array.Length); $index++) {
            $stringBuffer.append_1('{')
            $index2 = 0
            for (; ($index2 -lt $array[$index].Length); $index2++) {
                $stringBuffer.appendint_1([JR]::d2i($array[$index][$index2]))
                if (($index2 -lt [JR]::i32($array[$index].Length - 1))) {
                    $stringBuffer.append_1(', ')
                }
            }
            $stringBuffer.append_1('}')
            if (($index -lt [JR]::i32($array.Length - 1))) {
                $stringBuffer.append_1(", `n")
            }
        }
        return $stringBuffer.toString_0()
        return $null
    }
    static [object] toString_1([array]$array) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $index = 0
        for (; ($index -lt $array.Length); $index++) {
            $stringBuffer.append_1('{')
            $index2 = 0
            for (; ($index2 -lt $array[$index].Length); $index2++) {
                $stringBuffer.append_1('{')
                $index3 = 0
                for (; ($index3 -lt $array[$index][$index2].Length); $index3++) {
                    $stringBuffer.appendint_1([JR]::d2i($array[$index][$index2][$index3]))
                    if (($index3 -lt [JR]::i32($array[$index][$index2].Length - 1))) {
                        $stringBuffer.append_1(', ')
                    }
                }
                $stringBuffer.append_1('}')
                if (($index2 -lt [JR]::i32($array[$index].Length - 1))) {
                    $stringBuffer.append_1(', ')
                }
            }
            $stringBuffer.append_1('}')
            if (($index -lt [JR]::i32($array.Length - 1))) {
                $stringBuffer.append_1(", `n")
            }
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


