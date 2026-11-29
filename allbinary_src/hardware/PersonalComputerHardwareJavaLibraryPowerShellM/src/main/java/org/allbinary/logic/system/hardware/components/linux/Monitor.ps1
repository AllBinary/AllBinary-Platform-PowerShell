# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux

class Monitor : JObject {
    static [string] $jinterfaces = ' HardwareComponentInterface MonitorInterface '
    [object] $data = $null

    [void] initFields_Monitor() {
    }
    [object] jinit_Monitor_1($data_l) {
        $this.jinit_JObject_0()
        $this.initFields_Monitor()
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


