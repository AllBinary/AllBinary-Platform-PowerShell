# Generated Code Do Not Modify
# package org.allbinary.logic.string.tokens

class Tokenizer : JObject {
    [object] $sep = $null
    [object] $endSep = $null

    [void] initFields_Tokenizer() {
        $this.endSep = [StringUtil]::getInstance_0().EMPTY_STRING
    }
    [object] jinit_Tokenizer_1($sep_l) {
        $this.jinit_JObject_0()
        $this.initFields_Tokenizer()
        if (([TsUtil]::getInstance_0().compareTo_2($sep_l, [StringUtil]::getInstance_0().EMPTY_STRING) -eq 0)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Sep provided is not valid'))
        }
        $this.sep = $sep_l
        return $this
    }
    [void] setSep_1($sep_l) {
        $this.sep = $sep_l
    }
    [void] setEndSep_1($endSep_l) {
        $this.endSep = $endSep_l
    }
    [object] getInsideSep_1($string) {
        $tokenList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $index = 0
        $size = $string.length_0()
        while (($index -lt $size)) {
            $index = $string.indexOf_2($this.sep, $index)
            if (($index -ne [JR]::i32(-1))) {
                $end = $string.indexOf_2($this.endSep, [JR]::i32($index + $this.sep.length_0()))
                if (($end -ne [JR]::i32(-1))) {
                    $tokenList.add_1($string.substring_2([JR]::i32($index + $this.sep.length_0()), [JR]::i32($end - ([JR]::i32($this.endSep.length_0() - 1)))))
                    $index = [JR]::i32($end + $this.endSep.length_0())
                } else {
                }
            } else {
                break
            }
        }
        return $tokenList
        return $null
    }
    [object] getTokensFromString_2($string, $tokenVector) {
        $index = 0
        $end = 0
        while (($index -lt $string.length_0())) {
            $end = $string.indexOf_2($this.sep, $index)
            if (($end -ne [JR]::i32(-1))) {
                $tokenVector.add_1($string.substring_2($index, $end))
                $index = [JR]::i32($end + $this.sep.length_0())
            } else {
                $tokenVector.add_1($string.substring_2($index, $string.length_0()))
                break
            }
        }
        return $tokenVector
        return $null
    }
    [object] getTokens_1($stringVector) {
        $tokenHashtable = [StdUtil]::getInstance_0().createHashtable_0()
        $string = [StringUtil]::getInstance_0().EMPTY_STRING
        $end = 0
        $size = $stringVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $string = $stringVector.objectArray[$index]
            $end = $string.indexOf_1($this.sep)
            if (($end -ge 0)) {
                $tokenHashtable.put_2($string.substring_2(0, $end), $string.substring_2([JR]::i32($end + 1), $string.length_0()))
            }
        }
        return $tokenHashtable
        return $null
    }
}


