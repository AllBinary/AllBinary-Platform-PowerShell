# Generated Code Do Not Modify
# package org.allbinary.logic.string

class SpecialCharacterUtil : JObject {

    [void] initFields_SpecialCharacterUtil() {
    }

    [object] jinit_SpecialCharacterUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_SpecialCharacterUtil()
        return $this
    }
    static [object] getHashMap_0() {
        $commonSeps = [CommonSeps]::getInstance_0()
        $commonPhoneStrings = [CommonPhoneStrings]::getInstance_0()
        $stringUtil = [StringUtil]::getInstance_0()
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2('!', $stringUtil.EMPTY_STRING)
        $hashMap.put_2('@', $stringUtil.EMPTY_STRING)
        $hashMap.put_2($commonPhoneStrings.POUND, $stringUtil.EMPTY_STRING)
        $hashMap.put_2('$', $stringUtil.EMPTY_STRING)
        $hashMap.put_2('%', $stringUtil.EMPTY_STRING)
        $hashMap.put_2('^', $stringUtil.EMPTY_STRING)
        $hashMap.put_2($commonSeps.AMPERSAND, $stringUtil.EMPTY_STRING)
        $hashMap.put_2($commonPhoneStrings.STAR, $stringUtil.EMPTY_STRING)
        $hashMap.put_2($commonSeps.PARENTHESIS_OPEN, $stringUtil.EMPTY_STRING)
        $hashMap.put_2($commonSeps.PARENTHESIS_CLOSE, $stringUtil.EMPTY_STRING)
        $hashMap.put_2($commonSeps.DASH, $stringUtil.EMPTY_STRING)
        $hashMap.put_2($commonSeps.UNDERSCORE, $stringUtil.EMPTY_STRING)
        $hashMap.put_2([MathData]::getInstance_0().PLUS, $stringUtil.EMPTY_STRING)
        $hashMap.put_2($commonSeps.EQUALS, $stringUtil.EMPTY_STRING)
        $hashMap.put_2("\", $stringUtil.EMPTY_STRING)
        $hashMap.put_2('|', $stringUtil.EMPTY_STRING)
        $hashMap.put_2([AbPathData]::getInstance_0().EXTENSION_SEP, $stringUtil.EMPTY_STRING)
        $hashMap.put_2(',', $stringUtil.EMPTY_STRING)
        $hashMap.put_2('<', $stringUtil.EMPTY_STRING)
        $hashMap.put_2('>', $stringUtil.EMPTY_STRING)
        $hashMap.put_2('?', $stringUtil.EMPTY_STRING)
        $hashMap.put_2([AbPathData]::getInstance_0().SEPARATOR, $stringUtil.EMPTY_STRING)
        $hashMap.put_2('~', $stringUtil.EMPTY_STRING)
        $hashMap.put_2('`', $stringUtil.EMPTY_STRING)
        return $hashMap
        return $null
    }
}


