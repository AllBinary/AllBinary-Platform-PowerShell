# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux

class HardDriveController : JObject {
    static [string] $jinterfaces = ' HardwareComponentInterface HardDriveControllerInterface '
    [object] $data = $null

    [void] initFields_HardDriveController() {
    }
    [object] jinit_HardDriveController_1($data_l) {
        $this.jinit_JObject_0()
        $this.initFields_HardDriveController()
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


