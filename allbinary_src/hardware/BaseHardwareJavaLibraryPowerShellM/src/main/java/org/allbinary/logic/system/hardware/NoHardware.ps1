# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware

class NoHardware : JObject {
    static [string] $jinterfaces = ' HardwareInterface '
    static [object] $instance = $null

    static NoHardware() {
        [NoHardware]::instance = [NoHardware]::new().jinit_NoHardware_0()
    }

    [void] initFields_NoHardware() {
    }

    [object] jinit_NoHardware_0() {
        $this.jinit_JObject_0()
        $this.initFields_NoHardware()
        return $this
    }
    static [object] getInstance_0() {
        return [NoHardware]::instance
        return $null
    }
    [object] getComponent_1($index) {
        return [NoHardwareComponent]::getInstance_0()
        return $null
    }
    [object] toString_0() {
        return 'No Hardware'
        return $null
    }
    [object] compareTo_1($hardwareInterface) {
        return $true
        return $null
    }
    [object] difference_1($hardwareInterface) {
        return [StdUtil]::getInstance_0().NULL_TABLE
        return $null
    }
}


