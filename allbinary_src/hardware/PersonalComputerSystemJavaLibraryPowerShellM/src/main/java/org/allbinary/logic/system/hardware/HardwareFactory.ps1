# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware

class HardwareFactory : JObject {
    static [object] $instance = $null

    static HardwareFactory() {
        [HardwareFactory]::instance = [HardwareFactory]::new().jinit_HardwareFactory_0()
    }

    [void] initFields_HardwareFactory() {
    }
    static [object] getInstance_0() {
        return [HardwareFactory]::instance
        return $null
    }
    [object] jinit_HardwareFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_HardwareFactory()
        return $this
    }
    static [object] getInstance_1($os) {
        try {
            $operatingSystems = [OperatingSystems]::getInstance_0()
            if (([JR]::eq($os.getName_0().compareTo_1($operatingSystems.LINUX), 0))) {
                return [LinuxHardware]::new().jinit_LinuxHardware_0()
            } elseif (($os.getName_0().indexOf_1($operatingSystems.WINDOWS) -ge 0)) {
                return [WindowsHardware]::new().jinit_WindowsHardware_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Hardware Imp for: ' + $os.getName_0())))
        } catch {
            $jcaughtN68198 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68198, [Exception])) {
                $e = $jcaughtN68198
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN68198
            }
        }
        return $null
    }
}


