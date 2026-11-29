# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux

class Bridge : JObject {
    static [string] $jinterfaces = ' HardwareComponentInterface BridgeInterface '
    [object] $data = $null

    [void] initFields_Bridge() {
    }
    [object] jinit_Bridge_1($data_l) {
        $this.jinit_JObject_0()
        $this.initFields_Bridge()
        $this.data = $data_l
        return $this
    }
    [object] compareTo_1($componentInterface) {
        return $true
        return $null
    }
    [object] toString_0() {
        return $this.data
        return $null
    }
}


