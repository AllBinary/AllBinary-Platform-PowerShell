# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing.client

class AbeLicenseClient : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $MINSERVERS = 0

    [void] initFields_AbeLicenseClient() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.MINSERVERS = 3
    }
    [object] jinit_AbeLicenseClient_0() {
        $this.jinit_JObject_0()
        $this.initFields_AbeLicenseClient()
        return $this
    }
    [object] get_1($abeClientInformation) {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.GET)
            $xmlRpcAbeLicenseClient = [XmlRpcAbeLicenseRetrievalClient]::new().jinit_XmlRpcAbeLicenseRetrievalClient_1($abeClientInformation)
            $abeLicenseInterface = $xmlRpcAbeLicenseClient.get_1($null)
            $licenseId = $abeLicenseInterface.getLicenseId_0()
            $servers = $abeLicenseInterface.getServers_0()
            $isNewLicenseId = $false
            $isBetterServerList = $false
            $stringValidationUtil = [StringValidationUtil]::getInstance_0()
            if (($stringValidationUtil.isEmpty_1($abeClientInformation.getLicenseId_0()) -and (-not $abeClientInformation.isSameId_1($licenseId)))) {
                $isNewLicenseId = $true
            }
            if ((($servers.size_0() -ge $this.MINSERVERS) -and $abeClientInformation.isLargerOrDifferentServerList_1($servers))) {
                $isBetterServerList = $true
            }
            if (($isBetterServerList -or $isNewLicenseId)) {
                $initInfo = [LicenseInitInfoUtil]::getInstance_0().read_0()
                $initInfo.setLicenseId_1($licenseId)
                $initInfo.setServerList_1($servers)
                [LicenseInitInfoUtil]::getInstance_0().write_1($initInfo)
                $abeClientInformation.init_0()
            }
            $this.logUtil.putF_3($this.commonStrings.END, $this, $this.commonStrings.GET)
            return $abeLicenseInterface
        } catch {
            $jcaughtN69351 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69351, [Exception])) {
                $e = $jcaughtN69351
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69351
            }
        }
        return $null
    }
}


