# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.solaris

class SolarisOperatingSystemFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static SolarisOperatingSystemFactory() {
        [SolarisOperatingSystemFactory]::instance = [SolarisOperatingSystemFactory]::new().jinit_SolarisOperatingSystemFactory_0()
    }

    [void] initFields_SolarisOperatingSystemFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [SolarisOperatingSystemFactory]::instance
        return $null
    }
    [object] jinit_SolarisOperatingSystemFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_SolarisOperatingSystemFactory()
        return $this
    }
    [object] getOperatingSystemInstance_0() {
        try {
            $operatingSystems = [OperatingSystems]::getInstance_0()
            $osName = [SystemProperties]::getInstance_0().getName_0()
            $operatingSystemInterface = $null
            if (([JR]::eq($osName.compareTo_1($operatingSystems.SOLARIS), 0))) {
                $operatingSystemInterface = [SolarisOS]::new().jinit_SolarisOS_0()
            } else {
                if ($operatingSystems.isUnknownSpecificOSAllowed_0()) {
                    $operatingSystemInterface = [SolarisOS]::new().jinit_SolarisOS_0()
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Specific Solaris OS Not Supported: ' + $osName)))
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


