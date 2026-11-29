# Generated Code Do Not Modify
# package org.allbinary.logic.system.os

class OperatingSystemFactory : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $genericOperatingSystem = $null
    [object] $hasDetected = $false
    static [object] $instance = $null

    static OperatingSystemFactory() {
        [OperatingSystemFactory]::instance = [OperatingSystemFactory]::new().jinit_OperatingSystemFactory_0()
    }

    [void] initFields_OperatingSystemFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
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
        try {
            $operatingSystems = [OperatingSystems]::getInstance_0()
            $systemProperties = [SystemProperties]::getInstance_0()
            $osName = $systemProperties.getName_0()
            $osArch = $systemProperties.getArch_0()
            $osVersion = $systemProperties.getVersion_0()
            if ((-not $this.hasDetected)) {
                $this.logUtil.putF_3(('osName: ' + $osName), $this, $this.commonStrings.GET_INSTANCE)
                $this.hasDetected = $true
                if (($osName.indexOf_1($operatingSystems.LINUX) -ge 0)) {
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().FACTORYERROR)) {
                        $this.logUtil.putF_3('Found a Linux OS', $this, $this.commonStrings.GET_INSTANCE)
                    }
                    $this.genericOperatingSystem = [LinuxOperatingSystemFactory]::getInstance_0().getOperatingSystemInstance_0()
                } elseif (($osName.indexOf_1($operatingSystems.WINDOWS) -ge 0)) {
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().FACTORYERROR)) {
                        $this.logUtil.putF_3('Found a Windows OS', $this, $this.commonStrings.GET_INSTANCE)
                    }
                    $this.genericOperatingSystem = [WindowsOperatingSystemFactory]::getInstance_0().getOperatingSystemInstance_0()
                } elseif (($osName.indexOf_1($operatingSystems.SOLARIS) -ge 0)) {
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().FACTORYERROR)) {
                        $this.logUtil.putF_3('Found a Solaris OS', $this, $this.commonStrings.GET_INSTANCE)
                    }
                    $this.genericOperatingSystem = [SolarisOperatingSystemFactory]::getInstance_0().getOperatingSystemInstance_0()
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1([StringMaker]::new().jinit_StringMaker_0().append_1('OS Not Supported: ').append_1($osName).toString_0()))
                }
                $log = [LogFactory]::getInstanceF_3([StringMaker]::new().jinit_StringMaker_0().append_1('OperatingSystem Info: ').append_1([StringUtil]::getInstance_0().toString_1($this.genericOperatingSystem)).toString_0(), $this, $this.commonStrings.GET_INSTANCE)
                [JSystem]::out.println_1($log.toString_0())
                $this.logUtil.putL_1($log)
            }
            return $this.genericOperatingSystem
        } catch {
            $jcaughtN69962 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69962, [Exception])) {
                $e = $jcaughtN69962
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().FACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return [NoOperatingSystem]::NO_OPERATING_SYSTEM
            } else {
                throw $jcaughtN69962
            }
        }
        return $null
    }
}


