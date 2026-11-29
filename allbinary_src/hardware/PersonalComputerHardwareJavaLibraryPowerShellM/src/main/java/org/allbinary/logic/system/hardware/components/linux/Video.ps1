# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux

class Video : JObject {
    static [string] $jinterfaces = ' HardwareComponentInterface VideoInterface '
    [object] $data = $null

    [void] initFields_Video() {
    }
    [object] jinit_Video_1($data_l) {
        $this.jinit_JObject_0()
        $this.initFields_Video()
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


