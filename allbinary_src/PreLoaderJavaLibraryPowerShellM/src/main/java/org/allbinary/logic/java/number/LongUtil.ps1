# Generated Code Do Not Modify
# package org.allbinary.logic.java.number

class LongUtil : JObject {

    [void] initFields_LongUtil() {
    }
    [object] jinit_LongUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_LongUtil()
        return $this
    }
    static [object] fillIn_1($end) {
        $frameStringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        if (($frameStringBuffer.length_0() -lt [LongData]::MAX_LONG_LENGTH)) {
            $commonPhoneStrings = [CommonPhoneStrings]::getInstance_0()
            $size = [JR]::i32([LongData]::MAX_LONG_LENGTH - $frameStringBuffer.length_0())
            $index = 0
            for (; ($index -lt $size); $index++) {
                $frameStringBuffer.append_1($commonPhoneStrings.ZERO)
            }
        }
        $frameStringBuffer.append_1($end)
        return $frameStringBuffer.toString_0()
        return $null
    }
}


