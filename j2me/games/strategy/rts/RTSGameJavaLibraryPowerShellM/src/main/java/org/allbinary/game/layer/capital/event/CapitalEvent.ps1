# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital.event

class CapitalEvent : AllBinaryEventObject {
    [object] $value = 0

    [void] initFields_CapitalEvent() {
    }
    [object] jinit_CapitalEvent_1($anyType) {
        $this.jinit_AllBinaryEventObject_1($anyType)
        $this.initFields_CapitalEvent()
        return $this
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1("CapitalEvent: Value: `n")
        $stringBuffer.appendint_1($this.getValue_0())
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getValue_0() {
        return $this.value
        return $null
    }
    [void] setValue_1($value_l) {
        $this.value = $value_l
    }
}


