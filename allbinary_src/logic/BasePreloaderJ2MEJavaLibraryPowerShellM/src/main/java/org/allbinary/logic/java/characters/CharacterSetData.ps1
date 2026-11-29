# Generated Code Do Not Modify
# package org.allbinary.logic.java.characters

class CharacterSetData : JObject {
    [object] $US_ASCII = $null
    [object] $ISO_8859_1 = $null
    [object] $UTF_8 = $null
    [object] $UTF_16 = $null
    [object] $UTF_16BE = $null
    [object] $UTF_16LE = $null
    static [object] $instance = $null

    static CharacterSetData() {
        [CharacterSetData]::instance = [CharacterSetData]::new().jinit_CharacterSetData_0()
    }

    [void] initFields_CharacterSetData() {
        $this.US_ASCII = 'US-ASCII'
        $this.ISO_8859_1 = 'ISO-8859-1'
        $this.UTF_8 = 'UTF-8'
        $this.UTF_16 = 'UTF-16'
        $this.UTF_16BE = 'UTF-16BE'
        $this.UTF_16LE = 'UTF-16LE'
    }
    static [object] getInstance_0() {
        return [CharacterSetData]::instance
        return $null
    }
    [object] jinit_CharacterSetData_0() {
        $this.jinit_JObject_0()
        $this.initFields_CharacterSetData()
        return $this
    }
}


