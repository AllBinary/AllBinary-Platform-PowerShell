# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.linux

class LinuxOperatingSystemFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static LinuxOperatingSystemFactory() {
        [LinuxOperatingSystemFactory]::instance = [LinuxOperatingSystemFactory]::new().jinit_LinuxOperatingSystemFactory_0()
    }

    [void] initFields_LinuxOperatingSystemFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [LinuxOperatingSystemFactory]::instance
        return $null
    }
    [object] jinit_LinuxOperatingSystemFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_LinuxOperatingSystemFactory()
        return $this
    }
    [object] getOperatingSystemInstance_0() {
        try {
            $operatingSystems = [OperatingSystems]::getInstance_0()
            $osName = [SystemProperties]::getInstance_0().getName_0()
            $operatingSystemInterface = $null
            if (([JR]::eq($osName.compareTo_1($operatingSystems.LINUX), 0))) {
                $operatingSystemInterface = [LinuxOS]::new().jinit_LinuxOS_0()
            } else {
                if ($operatingSystems.isUnknownSpecificOSAllowed_0()) {
                    $operatingSystemInterface = [LinuxOS]::new().jinit_LinuxOS_0()
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Specific Linux OS Not Supported: ' + $osName)))
                }
            }
            return $operatingSystemInterface
        } catch {
            $jcaughtN67214 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67214, [Exception])) {
                $e = $jcaughtN67214
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().FACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            return [NoOperatingSystem]::NO_OPERATING_SYSTEM
            } else {
                throw $jcaughtN67214
            }
        }
        return $null
    }
}


