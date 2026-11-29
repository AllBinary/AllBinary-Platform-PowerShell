# Generated Code Do Not Modify
# package org.allbinary.logic.string

class StringValidationJSEUtil : JObject {

    [void] initFields_StringValidationJSEUtil() {
    }
    [object] jinit_StringValidationJSEUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_StringValidationJSEUtil()
        return $this
    }
    static [object] isBlank_1($string) {
        $len = $string.length_0()
        $i = 0
        for (; ($i -lt $len); $i++) {
            $c = $string.charAt_1($i)
            if (([JR]::eq([JCharacter]::isWhitespace_1($c), $false))) {
                return $false
            }
        }
        return $true
        return $null
    }
}


