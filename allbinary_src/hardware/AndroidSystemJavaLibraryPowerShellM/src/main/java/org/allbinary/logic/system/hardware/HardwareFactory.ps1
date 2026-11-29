# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware

class HardwareFactory : JObject {
    [object] $logUtil = $null
    [object] $tsUtil = $null
    static [object] $instance = $null

    static HardwareFactory() {
        [HardwareFactory]::instance = [HardwareFactory]::new().jinit_HardwareFactory_0()
    }

    [void] initFields_HardwareFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tsUtil = [TsUtil]::getInstance_0()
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
    [object] getInstance_1($os) {
        try {
            $operatingSystems = [OperatingSystems]::getInstance_0()
            if (($this.tsUtil.compareTo_2($os.getName_0(), $operatingSystems.ANDROID) -eq 0)) {
                return [AndroidHardware]::new().jinit_AndroidHardware_0()
            } elseif (($this.tsUtil.compareTo_2($os.getName_0(), $operatingSystems.HARMONY) -eq 0)) {
                return [AndroidHardware]::new().jinit_AndroidHardware_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Hardware Imp for: ' + $os.getName_0())))
        } catch {
            $jcaughtN68698 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68698, [Exception])) {
                $e = $jcaughtN68698
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4('Ignoring Exception Returning NoHardware', $this, $commonStrings.GET_INSTANCE, $e)
            return [NoHardware]::new().jinit_NoHardware_0()
            } else {
                throw $jcaughtN68698
            }
        }
        return $null
    }
}


