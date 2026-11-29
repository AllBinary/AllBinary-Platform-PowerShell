# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class ClientInformation : JObject {
    static [string] $jinterfaces = ' AbeClientInformationInterface '
    [object] $operatingSystemInterface = $null
    [object] $tsUtil = $null
    [object] $name = $null
    [object] $shortName = $null
    [object] $version = $null
    [object] $specialName = $null
    [object] $hardSale = $false
    [object] $licenseId = $null
    [object] $licenseServers = $null

    [void] initFields_ClientInformation() {
        $this.operatingSystemInterface = [NoOperatingSystem]::NO_OPERATING_SYSTEM
        $this.tsUtil = [TsUtil]::getInstance_0()
        $this.hardSale = $true
        $this.licenseId = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.licenseServers = [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
    }
    [object] jinit_ClientInformation_4($name_l, $version_l, $specialName_l, $shortName_l) {
        $this.jinit_JObject_0()
        $this.initFields_ClientInformation()
        $this.name = $name_l
        $this.version = $version_l
        $this.specialName = $specialName_l
        $this.shortName = [StringMaker]::new().jinit_StringMaker_0().append_1($shortName_l).append_1([CommonSeps]::getInstance_0().UNDERSCORE).append_1($version_l).toString_0()
        $this.init_0()
        return $this
    }
    [void] init_0() {
    }
    [object] getOperatingSystemInterface_0() {
        return $this.operatingSystemInterface
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] getSpecialName_0() {
        return $this.specialName
        return $null
    }
    [object] getVersion_0() {
        return $this.version
        return $null
    }
    [object] getLicenseId_0() {
        return $this.licenseId
        return $null
    }
    [object] getLicenseServers_0() {
        return $this.licenseServers
        return $null
    }
    [object] getLicenseServer_1($index) {
        return $this.licenseServers.objectArray[$index]
        return $null
    }
    [object] getNumberOfLicenseServers_0() {
        return $this.licenseServers.size_0()
        return $null
    }
    [object] toHashtable_0() {
        $abeClientInformationData = [AbeClientInformationData]::getInstance_0()
        $genericOperatingSystem = $this.getOperatingSystemInterface_0()
        $clientInfoHashtable = [StdUtil]::getInstance_0().createHashtable_0()
        $clientInfoHashtable.put_2($abeClientInformationData.NAME, $this.name)
        $clientInfoHashtable.put_2($abeClientInformationData.VERSION, $this.version)
        $clientInfoHashtable.put_2($abeClientInformationData.SPECIALNAME, $this.specialName)
        $clientInfoHashtable.put_2($abeClientInformationData.LICENSEID, $this.getLicenseId_0())
        $clientInfoHashtable.put_2($abeClientInformationData.OSNAME, $genericOperatingSystem.getName_0())
        $clientInfoHashtable.put_2($abeClientInformationData.OSARCH, $genericOperatingSystem.getArch_0())
        $clientInfoHashtable.put_2($abeClientInformationData.OSVERSION, $genericOperatingSystem.getVersion_0())
        $clientInfoHashtable.put_2($abeClientInformationData.OS, $genericOperatingSystem.toString_0())
        $hardwareInterface = [SystemHardwareFactory]::getInstance_0().getInstance_1($genericOperatingSystem)
        $hardwareString = $hardwareInterface.toString_0()
        $clientInfoHashtable.put_2($abeClientInformationData.HARDWARE, $hardwareString)
        return $clientInfoHashtable
        return $null
    }
    [object] isSameId_1($alicenseId) {
        if (($this.tsUtil.compareTo_2($this.getLicenseId_0(), $alicenseId) -eq 0)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] isLargerOrDifferentServerList_1($list) {
        $size = [JR]::i32($list.size_0() - 1)
        $currentSize = [JR]::i32($this.licenseServers.size_0() - 1)
        if (($size -gt $currentSize)) {
            return $true
        }
        $index = $size
        for (; ($index -ge 0); $index--) {
            $newServerName = $list.objectArray[$index]
            $index2 = $currentSize
            for (; ($index2 -ge 0); $index2--) {
                $nextOldServerName = $this.licenseServers.objectArray[$index]
                if (($this.tsUtil.compareTo_2($newServerName, $nextOldServerName) -ne 0)) {
                    return $true
                }
            }
        }
        return $false
        return $null
    }
    [void] setHardSale_1($hardSale_l) {
        $this.hardSale = $hardSale_l
    }
    [object] isHardSale_0() {
        return $this.hardSale
        return $null
    }
    [void] setOperatingSystemInterface_1($operatingSystemInterface_l) {
        $this.operatingSystemInterface = $operatingSystemInterface_l
    }
    [void] setLicenseId_1($licenseId_l) {
        $this.licenseId = $licenseId_l
    }
    [void] setLicenseServers_1($licenseServers_l) {
        $this.licenseServers = $licenseServers_l
    }
    [object] toShortString_0() {
        return $this.shortName
        return $null
    }
}


