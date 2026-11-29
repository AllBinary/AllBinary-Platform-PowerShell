# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.windows

class WindowsHardware : JObject {
    static [string] $jinterfaces = ' HardwareInterface '
    [object] $componentInterfaceVector = $null
    [object] $videoInterfaceVector = $null
    [object] $hardDriveControllerInterfaceVector = $null
    [object] $cpuInterfaceVector = $null
    [object] $usbInterfaceVector = $null
    [object] $ethernetInterfaceVector = $null
    [object] $multimediaInterfaceVector = $null
    [object] $fireWireInterfaceVector = $null
    [object] $bridgeInterfaceVector = $null
    [object] $hardDriveInterfaceVector = $null
    [object] $macInterfaceVector = $null
    [object] $monitorInterfaceVector = $null
    [object] $NAME = $null
    [object] $MINHARDWARE = 0
    [object] $componentFactory = $null

    [void] initFields_WindowsHardware() {
        $this.NAME = 'Windows Hardware Profile'
        $this.MINHARDWARE = 0
        $this.componentFactory = [ComponentFactory]::getInstance_0()
    }
    [object] jinit_WindowsHardware_0() {
        $this.jinit_JObject_0()
        $this.initFields_WindowsHardware()
        try {
            $this.componentInterfaceVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $this.videoInterfaceVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $this.hardDriveControllerInterfaceVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $this.cpuInterfaceVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $this.usbInterfaceVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $this.ethernetInterfaceVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $this.multimediaInterfaceVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $this.fireWireInterfaceVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $this.bridgeInterfaceVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $this.hardDriveInterfaceVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $this.macInterfaceVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $this.monitorInterfaceVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            if (($this.componentInterfaceVector.size_0() -lt $this.MINHARDWARE)) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('Not Enough Data For A Valid License On Windows'))
            }
        } catch {
            $jcaughtN69593 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69593, [Exception])) {
                $e = $jcaughtN69593
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69593
            }
        }
        return $this
    }
    [object] getComponentType_1($component) {
        if (($component.indexOf_1($this.componentFactory.ETHERNET.toString_0()) -ge 0)) {
            return $this.componentFactory.ETHERNET.toString_0()
        } elseif (($component.indexOf_1($this.componentFactory.BRIDGE.toString_0()) -ge 0)) {
            return $this.componentFactory.BRIDGE.toString_0()
        } elseif (($component.indexOf_1($this.componentFactory.IDE.toString_0()) -ge 0)) {
            return $this.componentFactory.IDE.toString_0()
        } elseif (($component.indexOf_1($this.componentFactory.MULTIMEDIA.toString_0()) -ge 0)) {
            return $this.componentFactory.MULTIMEDIA.toString_0()
        } elseif (($component.indexOf_1($this.componentFactory.SCSI.toString_0()) -ge 0)) {
            return $this.componentFactory.SCSI.toString_0()
        } elseif (($component.indexOf_1($this.componentFactory.USB.toString_0()) -ge 0)) {
            return $this.componentFactory.USB.toString_0()
        } elseif (($component.indexOf_1($this.componentFactory.VGA.toString_0()) -ge 0)) {
            return $this.componentFactory.VGA.toString_0()
        } else {
            return $null
        }
        return $null
    }
    [object] getMultimedia_1($index) {
        return $this.multimediaInterfaceVector.get_1($index)
        return $null
    }
    [object] getBridge_1($index) {
        return $this.bridgeInterfaceVector.get_1($index)
        return $null
    }
    [object] getCpu_1($index) {
        return $this.cpuInterfaceVector.get_1($index)
        return $null
    }
    [object] getEthernet_1($index) {
        return $this.ethernetInterfaceVector.get_1($index)
        return $null
    }
    [object] getFireWire_1($index) {
        return $this.fireWireInterfaceVector.get_1($index)
        return $null
    }
    [object] getHardDriveController_1($index) {
        return $this.hardDriveControllerInterfaceVector.get_1($index)
        return $null
    }
    [object] getHardDrive_1($index) {
        return $this.hardDriveInterfaceVector.get_1($index)
        return $null
    }
    [object] getMachineAccessControlAddress_1($index) {
        return $this.macInterfaceVector.get_1($index)
        return $null
    }
    [object] getMonitor_1($index) {
        return $this.monitorInterfaceVector.get_1($index)
        return $null
    }
    [object] getUsb_1($index) {
        return $this.usbInterfaceVector.get_1($index)
        return $null
    }
    [object] getVideo_1($index) {
        return $this.videoInterfaceVector.get_1($index)
        return $null
    }
    [object] getComponent_1($index) {
        return $this.componentInterfaceVector.get_1($index)
        return $null
    }
    [object] toString_0() {
        $hardwareBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $size = $this.componentInterfaceVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $componentInterface = $this.componentInterfaceVector.get_1($index)
            $hardwareBuffer.append_1($componentInterface.toString_0())
            $hardwareBuffer.append_1([CommonSeps]::getInstance_0().NEW_LINE)
        }
        return $hardwareBuffer.toString_0()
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


