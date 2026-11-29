# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux

class Ethernet : JObject {
    static [string] $jinterfaces = ' HardwareComponentInterface EthernetInterface '
    [object] $data = $null

    [void] initFields_Ethernet() {
    }
    [object] jinit_Ethernet_1($data_l) {
        $this.jinit_JObject_0()
        $this.initFields_Ethernet()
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


