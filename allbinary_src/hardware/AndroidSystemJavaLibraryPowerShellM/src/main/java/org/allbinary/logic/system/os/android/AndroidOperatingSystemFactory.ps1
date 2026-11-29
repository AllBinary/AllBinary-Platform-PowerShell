# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.android

class AndroidOperatingSystemFactory : JObject {
    [object] $logUtil = $null
    [object] $tsUtil = $null
    static [object] $instance = $null

    static AndroidOperatingSystemFactory() {
        [AndroidOperatingSystemFactory]::instance = [AndroidOperatingSystemFactory]::new().jinit_AndroidOperatingSystemFactory_0()
    }

    [void] initFields_AndroidOperatingSystemFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tsUtil = [TsUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [AndroidOperatingSystemFactory]::instance
        return $null
    }
    [object] jinit_AndroidOperatingSystemFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AndroidOperatingSystemFactory()
        return $this
    }
    [object] getOperatingSystemInstance_0() {
        try {
            $GenericOperatingSystem = $null
            $systemProperties = [SystemProperties]::getInstance_0()
            $osName = $systemProperties.getName_0()
            if (($this.tsUtil.compareTo_2($osName, [OperatingSystems]::getInstance_0().ANDROID) -eq 0)) {
                $GenericOperatingSystem = [AndroidOS]::new().jinit_AndroidOS_0()
            } else {
                if ([OperatingSystems]::getInstance_0().isUnknownSpecificOSAllowed_0()) {
                    $GenericOperatingSystem = [AndroidOS]::new().jinit_AndroidOS_0()
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Specific Android OS Not Supported: ' + $osName)))
                }
            }
            return $GenericOperatingSystem
        } catch {
            $jcaughtN68447 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68447, [Exception])) {
                $e = $jcaughtN68447
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4('Failed to get OperatingSystem returning NoOperatingSystem', $this, $commonStrings.GET_INSTANCE, $e)
            return [NoOperatingSystem]::NO_OPERATING_SYSTEM
            } else {
                throw $jcaughtN68447
            }
        }
        return $null
    }
}


