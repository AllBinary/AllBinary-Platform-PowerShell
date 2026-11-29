# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.linux

class LinuxHardware : JObject {
    static [string] $jinterfaces = ' HardwareInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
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
    static [object] $PCIFILE = '/proc/pci'

    [void] initFields_LinuxHardware() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.NAME = 'Linux Hardware Profile'
        $this.MINHARDWARE = 5
    }
    [object] jinit_LinuxHardware_1($path) {
        $this.jinit_JObject_0()
        $this.initFields_LinuxHardware()
        $this.init_1($path)
        return $this
    }
    [object] jinit_LinuxHardware_0() {
        $this.jinit_JObject_0()
        $this.initFields_LinuxHardware()
        $this.init_1([LinuxHardware]::PCIFILE)
        if (($this.componentInterfaceVector.size_0() -lt $this.MINHARDWARE)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Not Enough Data For A Valid License On Linux'))
        }
        $cpu = [Cpu]::new().jinit_Cpu_0()
        if ((-not [JR]::isNull($cpu))) {
            $this.cpuInterfaceVector.add_1($cpu)
            $this.componentInterfaceVector.add_1($cpu)
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().OS)) {
            $this.logUtil.putF_3(('Hardware Data: ' + $this.toString_0()), $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [void] init_1($filePath) {
        $lineNumberReader = $null
        try {
            $this.init_2($lineNumberReader, $filePath)
        } catch {
            $jcaughtN91014 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN91014, [Exception])) {
                $e = $jcaughtN91014
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().OS)) {
                $this.logUtil.put_4(('Hardware Data: ' + $this.toString_0()), $this, $this.commonStrings.CONSTRUCTOR, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN91014
            }
        }
    }
    [void] init_2($lineNumberReader, $filePath) {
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
            $pciFile_l = [FileReader]::new().jinit_FileReader_1($filePath)
            $lineNumberReader = [LineNumberReader]::new().jinit_LineNumberReader_1($pciFile_l)
            if (([JR]::isNull($lineNumberReader))) {
                $fileVector = [SubDirectory]::getInstance_0().search_2($filePath, [AbFile]::createAbFile_1([FilePathData]::getInstance_0().PATH_START))
                if ((-not $fileVector.isEmpty_0())) {
                    $file = $fileVector.get_1(0)
                    $lineNumberReader = [LineNumberReader]::new().jinit_LineNumberReader_1([FileReader]::new().jinit_FileReader_1($file.getPath_0()))
                }
                if (([JR]::isNull($lineNumberReader))) {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Linux File Data'))
                }
            }
            if ((-not [JR]::isNull($lineNumberReader))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().OS)) {
                    $this.logUtil.putF_3('PCI File Found', $this, $this.commonStrings.CONSTRUCTOR)
                }
                $nextLine = $lineNumberReader.readLine_0()
                while ((-not [JR]::isNull($nextLine))) {
                    if ($this.isNextHardware_1($nextLine)) {
                        break
                    }
                    $nextLine = $lineNumberReader.readLine_0()
                }
                while ($this.isNextHardware_1($nextLine)) {
                    $componentData = [StringMaker]::new().jinit_StringMaker_0()
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().OS)) {
                        $this.logUtil.putF_3(('Found Hardware Device: ' + [JR]::str($this.componentInterfaceVector.size_0())), $this, $this.commonStrings.CONSTRUCTOR)
                    }
                    $componentData.append_1($nextLine)
                    $componentData.append_1([CommonSeps]::getInstance_0().NEW_LINE)
                    $nextLine = $lineNumberReader.readLine_0()
                    $componentType = [PCComponentFactory]::getInstance_0().getComponentType_1($nextLine)
                    while ($true) {
                        $componentData.append_1($nextLine)
                        $componentData.append_1([CommonSeps]::getInstance_0().NEW_LINE)
                        $nextLine = $lineNumberReader.readLine_0()
                        if ((([JR]::isNull($nextLine)) -or $this.isNextHardware_1($nextLine))) {
                            break
                        }
                    }
                    $componentInterface = [PCComponentFactory]::getInstance_0().getInstance_2($componentType, $componentData.toString_0())
                    if ((-not [JR]::isNull($componentInterface))) {
                        $this.componentInterfaceVector.add_1($componentInterface)
                    }
                }
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().OS)) {
                    $this.logUtil.putF_3('Could not load PCI File', $this, $this.commonStrings.CONSTRUCTOR)
                }
            }
            $lineNumberReader.close_0()
        } finally {
            if ((-not [JR]::isNull($lineNumberReader))) {
                $lineNumberReader.close_0()
            }
        }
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
            $hardwareBuffer.append_1('Component ')
            $hardwareBuffer.appendint_1($index)
            $hardwareBuffer.append_1(": `n")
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
    [object] isNextHardware_1($nextLine) {
        if ((-not [JR]::isNull($nextLine))) {
            $index = $nextLine.indexOf_1('Bus')
            if ((($index -ge 0) -and ($index -lt 4))) {
                return $true
            }
        }
        return $false
        return $null
    }
}


