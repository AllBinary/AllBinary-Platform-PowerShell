# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class AbeLicenseInterfaceFactory : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $time = 0L
    [object] $check = $false
    [object] $checkPeriod = 0
    [object] $abeLicenseInterface = $null
    static [object] $SINGLETON = $null

    static AbeLicenseInterfaceFactory() {
        [AbeLicenseInterfaceFactory]::SINGLETON = [AbeLicenseInterfaceFactory]::new().jinit_AbeLicenseInterfaceFactory_0()
    }

    [void] initFields_AbeLicenseInterfaceFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.time = 0L
        $this.check = $false
        $this.checkPeriod = 36000000
        $this.abeLicenseInterface = $null
    }
    static [object] getInstance_0() {
        return [AbeLicenseInterfaceFactory]::SINGLETON
        return $null
    }
    [object] jinit_AbeLicenseInterfaceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AbeLicenseInterfaceFactory()
        return $this
    }
    [object] getLicenseInstance_1($abeClientInformation) {
        if ($this.isTimeToGetKey_0()) {
            return $this.get_1($abeClientInformation)
        } else {
            return $this.abeLicenseInterface
        }
        return $null
    }
    [object] get_1($abeClientInformation) {
        try {
            $this.logUtil.putF_3('Getting Keys', $this, $this.commonStrings.GET)
            $this.abeLicenseInterface = [AbeNoLicense]::getInstance_0()
            $licenseClient = [AbeLicenseClient]::new().jinit_AbeLicenseClient_0()
            $this.abeLicenseInterface = $licenseClient.get_1($abeClientInformation)
            if ((-not [JR]::isNull($this.abeLicenseInterface))) {
                $this.logUtil.putF_3(('Default Key: ' + $this.abeLicenseInterface.getKey_1([AbeClientInformationData]::getInstance_0().KEY)), $this, $this.commonStrings.GET)
            }
            return $this.abeLicenseInterface
        } catch {
            $jcaughtN69318 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69318, [IOException])) {
                $e = $jcaughtN69318
            $this.logUtil.put_4('Licensing IO Error', $this, $this.commonStrings.GET, $e)
            throw [JR]::throwable([LicensingException]::new().jinit_LicensingException_1('License Server Connection Error'))
            } elseif ([JR]::instanceOf($jcaughtN69318, [Exception])) {
                $e = $jcaughtN69318
            $this.logUtil.put_4('Licensing Failure', $this, $this.commonStrings.GET, $e)
            throw [JR]::throwable([LicensingException]::new().jinit_LicensingException_1(('Unknown License Failure: ' + [JR]::getClass($this).getName_0())))
            } else {
                throw $jcaughtN69318
            }
        }
        return $null
    }
    [object] isTimeToGetKey_0() {
        $calendar = [Calendar]::getInstance_0()
        $currentTime = $calendar.getTimeInMillis_0()
        if (((((([JR]::isNull($this.abeLicenseInterface)) -or ([JR]::eq($this.abeLicenseInterface, [AbeNoLicense]::getInstance_0()))) -or (-not $this.abeLicenseInterface.hasKey_0())) -or $this.isCheck_0()) -or ([JR]::i64($currentTime - [long]($this.checkPeriod)) -gt $this.time))) {
            $this.abeLicenseInterface = $null
            $this.time = $currentTime
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] setCheck_1($check_l) {
        $this.check = $check_l
    }
    [object] isCheck_0() {
        return $this.check
        return $null
    }
}


