# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux

class Media : JObject {
    static [string] $jinterfaces = ' HardwareComponentInterface MediaInterface '
    [object] $data = $null

    [void] initFields_Media() {
    }
    [object] jinit_Media_1($data_l) {
        $this.jinit_JObject_0()
        $this.initFields_Media()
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


