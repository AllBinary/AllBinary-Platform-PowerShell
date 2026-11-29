# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.android

class AndroidHardware : JObject {
    static [string] $jinterfaces = ' HardwareInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $componentInterfaceVector = $null
    [object] $PROC_BUS_INPUT_DIRECTORY = $null
    [object] $DEVICES = $null
    [object] $MINHARDWARE = 0

    [void] initFields_AndroidHardware() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.componentInterfaceVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.PROC_BUS_INPUT_DIRECTORY = '/proc/bus/input/'
        $this.DEVICES = ($this.PROC_BUS_INPUT_DIRECTORY + 'devices/')
        $this.MINHARDWARE = 3
    }
    [object] jinit_AndroidHardware_0() {
        $this.jinit_JObject_0()
        $this.initFields_AndroidHardware()
        $this.init_1($this.DEVICES)
        $size = $this.componentInterfaceVector.size_0()
        if (($size -lt $this.MINHARDWARE)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Not Enough Data For A Valid License On Linux'))
        }
        return $this
    }
    [void] init_1($filePath) {
        $lineNumberReader = [NullCloseable]::NULL_CLOSEABLE
        try {
            $lineNumberReader = $this.get_1($filePath)
        } catch {
            $jcaughtN69939 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69939, [Exception])) {
                $e = $jcaughtN69939
            $this.logUtil.put_4(('Hardware Data: ' + $this.toString_0()), $this, $this.commonStrings.INIT, $e)
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69939
            }
        } finally {
            if ((-not [JR]::isNull($lineNumberReader))) {
                $lineNumberReader.close_0()
            }
        }
    }
    [object] get_1($filePath) {
        $this.componentInterfaceVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $pciFile = [FileReader]::new().jinit_FileReader_1($filePath)
        $lineNumberReader = [LineNumberReader]::new().jinit_LineNumberReader_1($pciFile)
        $this.logUtil.putF_3('File Found', $this, $this.commonStrings.CONSTRUCTOR)
        $nextLine = $lineNumberReader.readLine_0()
        while ((-not [JR]::isNull($nextLine))) {
            $nextLine = $lineNumberReader.readLine_0()
            $this.componentInterfaceVector.add_1([UnknownHardware]::new().jinit_UnknownHardware_1($nextLine))
        }
        return $lineNumberReader
        return $null
    }
    [object] getComponent_1($index) {
        return $this.componentInterfaceVector.get_1($index)
        return $null
    }
    [object] toString_0() {
        $stringBuilder = [StringMaker]::new().jinit_StringMaker_0()
        $size = $this.componentInterfaceVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $componentInterface = $this.componentInterfaceVector.get_1($index)
            $stringBuilder.append_1($componentInterface.toString_0())
            $stringBuilder.append_1([CommonSeps]::getInstance_0().NEW_LINE)
        }
        return $stringBuilder.toString_0()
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


