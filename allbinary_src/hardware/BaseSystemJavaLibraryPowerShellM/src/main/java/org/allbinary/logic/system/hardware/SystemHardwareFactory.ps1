# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware

class SystemHardwareFactory : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $hardwareInterface = $null
    static [object] $instance = $null

    static SystemHardwareFactory() {
        [SystemHardwareFactory]::instance = [SystemHardwareFactory]::new().jinit_SystemHardwareFactory_0()
    }

    [void] initFields_SystemHardwareFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.hardwareInterface = [NoHardware]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [SystemHardwareFactory]::instance
        return $null
    }
    [object] jinit_SystemHardwareFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_SystemHardwareFactory()
        return $this
    }
    [object] getInstance_1($operatingSystemInterface) {
        try {
            if (([JR]::eq($this.hardwareInterface, [NoHardware]::getInstance_0()))) {
                $this.hardwareInterface = [HardwareFactory]::getInstance_0().getInstance_1($operatingSystemInterface)
            }
            $this.logUtil.putF_3('Found Hardware', $this, $this.commonStrings.CONSTRUCTOR)
        } catch {
            $jcaughtN67039 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67039, [Exception])) {
                $e = $jcaughtN67039
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CONSTRUCTOR, $e)
            } else {
                throw $jcaughtN67039
            }
        }
        return $this.hardwareInterface
        return $null
    }
    static [object] static_toString_0() {
        $systemHardwareFactory = [SystemHardwareFactory]::getInstance_0()
        $osBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $osBuffer.append_1("Hardware Info: `n")
        if ((-not [JR]::isNull($systemHardwareFactory.hardwareInterface))) {
            $osBuffer.append_1($systemHardwareFactory.hardwareInterface.toString_0())
        } else {
            $osBuffer.append_1([StringUtil]::getInstance_0().NULL_STRING)
        }
        return $osBuffer.toString_0()
        return $null
    }
}


