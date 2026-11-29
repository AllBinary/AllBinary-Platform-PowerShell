# Generated Code Do Not Modify
# package org.allbinary.logic.java.character

class CharArrayFactory : JObject {
    [object] $zeroCharArray = $null
    static [object] $instance = $null

    static CharArrayFactory() {
        [CharArrayFactory]::instance = [CharArrayFactory]::new().jinit_CharArrayFactory_0()
    }

    [void] initFields_CharArrayFactory() {
        $this.zeroCharArray = [int[]]::new(0)
    }

    [object] jinit_CharArrayFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CharArrayFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [CharArrayFactory]::instance
        return $null
    }
    [object] getZeroCharArray_0() {
        return $this.zeroCharArray
        return $null
    }
}


