# Generated Code Do Not Modify
# package org.allbinary.logic.system.security

class AbKeys : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static AbKeys() {
        [AbKeys]::instance = [AbKeys]::new().jinit_AbKeys_0()
    }

    [void] initFields_AbKeys() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [AbKeys]::instance
        return $null
    }
    [object] jinit_AbKeys_0() {
        $this.jinit_JObject_0()
        $this.initFields_AbKeys()
        return $this
    }
    [object] getKey_2($abeClientInformation, $keyName) {
        try {
            $this.logUtil.putF_3(('Getting Key: ' + $keyName), $this, 'getKey')
            if ((((($keyName.compareTo_1('DirectX 8') -eq 0) -or ($keyName.compareTo_1('DirectX') -eq 0)) -or ($keyName.compareTo_1('Low Level') -eq 0)) -or ($keyName.compareTo_1('System Drivers') -eq 0))) {
                return 'Temp For Input Library'
            }
            return [AbeLicenseInterfaceFactory]::getInstance_0().getLicenseInstance_1($abeClientInformation).getKey_1($keyName)
        } catch {
            $jcaughtN68330 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68330, [LicensingException])) {
                $e = $jcaughtN68330
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN68330, [Exception])) {
                $e = $jcaughtN68330
            $this.logUtil.put_4('Licensing Failure', $this, 'getKey()', $e)
            throw [JR]::throwable([LicensingException]::new().jinit_LicensingException_1('Unknown License Failure'))
            } else {
                throw $jcaughtN68330
            }
        }
        return $null
    }
}


