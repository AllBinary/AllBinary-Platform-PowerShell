# Generated Code Do Not Modify
# package org.allbinary.logic.system.os

class OperatingSystemFactory : JObject {
    [object] $logUtil = $null
    [object] $genericOperatingSystem = $null
    [object] $hasDetected = $false
    static [object] $instance = $null

    static OperatingSystemFactory() {
        [OperatingSystemFactory]::instance = [OperatingSystemFactory]::new().jinit_OperatingSystemFactory_0()
    }

    [void] initFields_OperatingSystemFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.genericOperatingSystem = [NoOperatingSystem]::NO_OPERATING_SYSTEM
        $this.hasDetected = $false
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
            $systemProperties = [SystemProperties]::getInstance_0()
            $osName = $systemProperties.getName_0()
            if ((-not $this.hasDetected)) {
                $this.hasDetected = $true
                if (($osName.indexOf_1([OperatingSystems]::getInstance_0().ANDROID) -ge 0)) {
                    $this.logUtil.putF_3('Found a Android OS', $this, $commonStrings.GET_INSTANCE)
                    $this.genericOperatingSystem = [AndroidOperatingSystemFactory]::getInstance_0().getOperatingSystemInstance_0()
                    $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Operating System Info: ').append_1($this.genericOperatingSystem.toString_0()).toString_0(), $this, $commonStrings.GET_INSTANCE)
                } elseif (($osName.indexOf_1([OperatingSystems]::getInstance_0().HARMONY) -ge 0)) {
                    $this.logUtil.putF_3('Found a Harmony OS', $this, $commonStrings.GET_INSTANCE)
                    $this.genericOperatingSystem = [AndroidOperatingSystemFactory]::getInstance_0().getOperatingSystemInstance_0()
                    $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Operating System Info: ').append_1($this.genericOperatingSystem.toString_0()).toString_0(), $this, $commonStrings.GET_INSTANCE)
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1([StringMaker]::new().jinit_StringMaker_0().append_1('OS Not Supported: ').append_1($osName).toString_0()))
                }
            }
        } catch {
            $jcaughtN68404 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68404, [Exception])) {
                $e = $jcaughtN68404
            $this.genericOperatingSystem = [NoOperatingSystem]::NO_OPERATING_SYSTEM
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            } else {
                throw $jcaughtN68404
            }
        }
        return $this.genericOperatingSystem
        return $null
    }
}


