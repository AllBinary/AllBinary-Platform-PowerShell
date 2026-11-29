# Generated Code Do Not Modify
# package org.allbinary.logic.system.os

class OperatingSystemFactory : JObject {
    [object] $logUtil = $null
    [object] $genericOperatingSystem = $null
    static [object] $instance = $null

    static OperatingSystemFactory() {
        [OperatingSystemFactory]::instance = [OperatingSystemFactory]::new().jinit_OperatingSystemFactory_0()
    }

    [void] initFields_OperatingSystemFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.genericOperatingSystem = [NoOperatingSystem]::NO_OPERATING_SYSTEM
    }
    static [object] getInstance_0() {
        return [OperatingSystemFactory]::instance
        return $null
    }
    [object] jinit_OperatingSystemFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_OperatingSystemFactory()
        return $this
    }
    [object] getOperatingSystemInstance_0() {
        $commonStrings = [CommonStrings]::getInstance_0()
        try {
            $osString = [StringMaker]::new().jinit_StringMaker_0().append_1('OperatingSystem Info: ').append_1($this.genericOperatingSystem.toString_0()).toString_0()
            [JSystem]::out.println_1($osString)
            $this.logUtil.putF_3($osString, $this, $commonStrings.GET_INSTANCE)
        } catch {
            $jcaughtN68083 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68083, [Exception])) {
                $e = $jcaughtN68083
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            } else {
                throw $jcaughtN68083
            }
        }
        return $this.genericOperatingSystem
        return $null
    }
}


