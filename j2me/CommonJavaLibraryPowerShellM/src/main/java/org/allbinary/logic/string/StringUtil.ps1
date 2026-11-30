# Generated Code Do Not Modify
# package org.allbinary.logic.string

class StringUtil : JObject {
    [object] $INIT_STRING = $null
    [object] $NULL_STRING = $null
    [object] $EMPTY_STRING = $null
    [object] $ONE_EMPTY_STRING_ARRAY = $null
    [object] $ONE_EMPTY_STRING_ARRAY_OF_ARRAYS = $null
    [object] $stringArray = $null
    static [object] $instance = $null

    static StringUtil() {
        [StringUtil]::instance = [StringUtil]::new().jinit_StringUtil_0()
    }

    [void] initFields_StringUtil() {
        $this.INIT_STRING = [JString]::newString_1('')
        $this.NULL_STRING = 'null'
        $this.EMPTY_STRING = ''
        $this.ONE_EMPTY_STRING_ARRAY = [object[]]@(,($this.EMPTY_STRING))
        $this.ONE_EMPTY_STRING_ARRAY_OF_ARRAYS = [JR]::newArray2('object', 0, 0)
        $this.stringArray = [object[]]::new(0)
    }
    static [object] getInstance_0() {
        return [StringUtil]::instance
        return $null
    }
    [object] jinit_StringUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_StringUtil()
        return $this
    }
    [object] getNonNull_1($string) {
        return $string
        return $null
    }
    [object] getArrayInstance_0() {
        return $this.stringArray
        return $null
    }
    [object] count_2($string, $aChar) {
        $count = 0
        $size = $string.length_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            if (([JR]::eq($string.charAt_1($index), $aChar))) {
                $count++
            }
        }
        return $count
        return $null
    }
    [object] toString_1($anyType) {
        if ((-not [JR]::isNull($anyType))) {
            return $anyType.toString_0()
        } else {
            return $this.NULL_STRING
        }
        return $null
    }
}


