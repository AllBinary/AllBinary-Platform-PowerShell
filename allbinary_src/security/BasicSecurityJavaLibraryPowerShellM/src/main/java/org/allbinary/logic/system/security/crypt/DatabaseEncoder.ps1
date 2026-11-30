# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.crypt

class DatabaseEncoder : JObject {

    [void] initFields_DatabaseEncoder() {
    }
    [object] jinit_DatabaseEncoder_0() {
        $this.jinit_JObject_0()
        $this.initFields_DatabaseEncoder()
        return $this
    }
    static [object] encode_1($value) {
        try {
            $array = $value
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $index = 0
            for (; ($index -lt $array.Length); $index++) {
                $stringBuffer.append_1($array[$index].toString_0())
                if (($index -lt [JR]::i32($array.Length - 1))) {
                    $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
                }
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN66990 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN66990, [Exception])) {
                $e = $jcaughtN66990
            $commonStrings = [CommonStrings]::getInstance_0()
            [PreLogUtil]::putOE_4($commonStrings.EXCEPTION, 'DatabaseEncoder', 'decode', $e)
            return [StringUtil]::getInstance_0().EMPTY_STRING
            } else {
                throw $jcaughtN66990
            }
        }
        return $null
    }
    static [object] decode_1($value) {
        try {
            $tokenizer = [Tokenizer]::new().jinit_Tokenizer_1([CommonSeps]::getInstance_0().SPACE)
            $vector = $tokenizer.getTokensFromString_2($value, [BasicArrayListD]::new().jinit_BasicArrayListD_0())
            $size = $vector.size_0()
            $decode = [sbyte[]]::new($size)
            $byteOfData = $null
            $index = 0
            for (; ($index -lt $size); $index++) {
                $byteOfData = $vector.objectArray[$index]
                $decode[$index] = [JByte]::parseByte_1($byteOfData)
            }
            return $decode
        } catch {
            $jcaughtN67574 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67574, [Exception])) {
                $e = $jcaughtN67574
            $commonStrings = [CommonStrings]::getInstance_0()
            [PreLogUtil]::putSE_4($commonStrings.EXCEPTION, 'DatabaseEncoder', 'decode', $e)
            return [NullUtil]::getInstance_0().NULL_BYTE_ARRAY
            } else {
                throw $jcaughtN67574
            }
        }
        return $null
    }
}


