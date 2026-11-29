# Generated Code Do Not Modify
# package org.allbinary.logic.java

class PrimitiveArrayToString : JObject {

    [void] initFields_PrimitiveArrayToString() {
    }

    [object] jinit_PrimitiveArrayToString_0() {
        $this.jinit_JObject_0()
        $this.initFields_PrimitiveArrayToString()
        return $this
    }
    static [object] toString_1($floats) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $index = 0
        for (; ($index -lt $floats.Length); $index++) {
            $stringBuffer.appendfloat_1($floats[$index])
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


