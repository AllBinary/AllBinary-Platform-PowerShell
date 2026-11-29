# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.interfaces

class NoHardwareComponent : JObject {
    static [string] $jinterfaces = ' HardwareComponentInterface '
    static [object] $instance = $null

    static NoHardwareComponent() {
        [NoHardwareComponent]::instance = [NoHardwareComponent]::new().jinit_NoHardwareComponent_0()
    }

    [void] initFields_NoHardwareComponent() {
    }

    [object] jinit_NoHardwareComponent_0() {
        $this.jinit_JObject_0()
        $this.initFields_NoHardwareComponent()
        return $this
    }
    static [object] getInstance_0() {
        return [NoHardwareComponent]::instance
        return $null
    }
    [object] compareTo_1($componentInterface) {
        if (([JR]::eq($this, $componentInterface))) {
            return $true
        }
        return $false
        return $null
    }
    [object] toString_0() {
        return [StringUtil]::getInstance_0().NULL_STRING
        return $null
    }
}


