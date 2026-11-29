# Generated Code Do Not Modify
# package org.allbinary.data

class CamelCaseUtil : JObject {
    [object] $commonSeps = $null
    static [object] $instance = $null

    static CamelCaseUtil() {
        [CamelCaseUtil]::instance = [CamelCaseUtil]::new().jinit_CamelCaseUtil_0()
    }

    [void] initFields_CamelCaseUtil() {
        $this.commonSeps = [CommonSeps]::getInstance_0()
    }

    [object] jinit_CamelCaseUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_CamelCaseUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [CamelCaseUtil]::instance
        return $null
    }
    [object] getAsCamelCase_2($string, $stringBuilder) {
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        $stringBuilder.delete_2(0, $stringBuilder.length_0())
        $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $tokenizer = [Tokenizer]::new().jinit_Tokenizer_1($this.commonSeps.UNDERSCORE)
        $tokenizer.getTokensFromString_2($string, $list)
        $size = $list.size_0()
        $word = $null
        $i = 0
        for (; ($i -lt $size); $i++) {
            $word = $list.get_1($i)
            $word = $(if ($stringValidationUtil.isEmpty_1($word)) { ,($word) } else { ,([StringMaker]::new().jinit_StringMaker_0().appendchar_1([JCharacter]::toUpperCase_1($word.charAt_1(0))).append_1($word.substring_1(1).toLowerCase_0()).toString_0()) })
            $stringBuilder.append_1($word)
        }
        return $stringBuilder.toString_0()
        return $null
    }
}


