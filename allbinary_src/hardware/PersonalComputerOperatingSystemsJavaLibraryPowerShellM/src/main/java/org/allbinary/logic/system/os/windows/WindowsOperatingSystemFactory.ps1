# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.windows

class WindowsOperatingSystemFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static WindowsOperatingSystemFactory() {
        [WindowsOperatingSystemFactory]::instance = [WindowsOperatingSystemFactory]::new().jinit_WindowsOperatingSystemFactory_0()
    }

    [void] initFields_WindowsOperatingSystemFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [WindowsOperatingSystemFactory]::instance
        return $null
    }
    [object] jinit_WindowsOperatingSystemFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_WindowsOperatingSystemFactory()
        return $this
    }
    [object] getOperatingSystemInstance_0() {
        try {
            $operatingSystems = [OperatingSystems]::getInstance_0()
            $osName = [SystemProperties]::getInstance_0().getName_0()
            $operatingSystemInterface = $null
            if (([JR]::eq($osName.compareTo_1($operatingSystems.WINDOWS_NT), 0))) {
                $operatingSystemInterface = [WindowsOS]::new().jinit_WindowsOS_0()
            } elseif (([JR]::eq($osName.compareTo_1($operatingSystems.WINDOWS_10), 0))) {
                $operatingSystemInterface = [WindowsOS]::new().jinit_WindowsOS_0()
            } elseif (([JR]::eq($osName.compareTo_1($operatingSystems.WINDOWS_11), 0))) {
                $operatingSystemInterface = [WindowsOS]::new().jinit_WindowsOS_0()
            } elseif (([JR]::eq($osName.compareTo_1($operatingSystems.WINDOWS2000), 0))) {
                $operatingSystemInterface = [WindowsOS]::new().jinit_WindowsOS_0()
            } elseif (([JR]::eq($osName.compareTo_1($operatingSystems.WINDOWS_XP), 0))) {
                $operatingSystemInterface = [WindowsOS]::new().jinit_WindowsOS_0()
            } elseif (([JR]::eq($osName.compareTo_1($operatingSystems.WINDOWS_VISTA), 0))) {
                $operatingSystemInterface = [WindowsOS]::new().jinit_WindowsOS_0()
            } else {
                if ($operatingSystems.isUnknownSpecificOSAllowed_0()) {
                    $operatingSystemInterface = [WindowsOS]::new().jinit_WindowsOS_0()
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Specific Windows OS Not Supported: ' + $osName)))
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


