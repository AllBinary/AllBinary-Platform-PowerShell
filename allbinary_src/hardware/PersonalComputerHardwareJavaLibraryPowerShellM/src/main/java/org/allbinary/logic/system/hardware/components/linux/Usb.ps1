# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux

class Usb : JObject {
    static [string] $jinterfaces = ' HardwareComponentInterface UsbInterface '
    [object] $data = $null

    [void] initFields_Usb() {
    }
    [object] jinit_Usb_1($data_l) {
        $this.jinit_JObject_0()
        $this.initFields_Usb()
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


