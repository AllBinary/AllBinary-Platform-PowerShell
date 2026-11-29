# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class AbeClientLicense : JObject {
    static [string] $jinterfaces = ' AbeLicenseInterface '
    [object] $hashtable = $null
    [object] $id = $null
    [object] $servers = $null
    [object] $special = $null
    [object] $licenseType = $null

    [void] initFields_AbeClientLicense() {
    }
    [object] jinit_AbeClientLicense_1($hashtable_l) {
        $this.jinit_JObject_0()
        $this.initFields_AbeClientLicense()
        $this.hashtable = [StdUtil]::getInstance_0().createHashtable_0()
        $abeClientInformationData = [AbeClientInformationData]::getInstance_0()
        $keyValue = $hashtable_l.get_1($abeClientInformationData.KEY)
        if ((-not [JR]::isNull($keyValue))) {
            if ([JR]::instanceOf($keyValue, [JString])) {
                $this.hashtable.put_2($abeClientInformationData.KEY, $keyValue)
            }
        }
        $this.id = $hashtable_l.get_1($abeClientInformationData.LICENSEID)
        $vector = $hashtable_l.get_1($abeClientInformationData.LICENSESERVERS)
        $this.servers = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $size = $vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.servers.add_1($vector.get_1($index))
        }
        $stringUtil = [StringUtil]::getInstance_0()
        $this.setSpecial_1($stringUtil.getNonNull_1($hashtable_l.get_1($abeClientInformationData.SPECIAL)))
        $licenseTypeString = $stringUtil.getNonNull_1($hashtable_l.get_1($abeClientInformationData.LICENSE_TYPE))
        $this.licenseType = [LicenseTypeFactory]::getInstance_0().getInstance_1($licenseTypeString)
        return $this
    }
    static [object] hasRequiredKeys_1($resultHashtable) {
        $abeClientInformationData = [AbeClientInformationData]::getInstance_0()
        if (((($resultHashtable.containsKey_1($abeClientInformationData.LICENSEID) -and $resultHashtable.containsKey_1($abeClientInformationData.LICENSESERVERS)) -and $resultHashtable.containsKey_1($abeClientInformationData.KEY)) -and $resultHashtable.containsKey_1($abeClientInformationData.LICENSE_TYPE))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] hasKey_0() {
        return $this.isValid_0()
        return $null
    }
    [object] getKey_1($keyName) {
        return $this.hashtable.get_1($keyName)
        return $null
    }
    [object] getLicenseId_0() {
        return $this.id
        return $null
    }
    [object] getServers_0() {
        return $this.servers
        return $null
    }
    [object] isValid_0() {
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        if ((-not $stringValidationUtil.isEmpty_1($this.getKey_1([AbeClientInformationData]::getInstance_0().KEY)))) {
            return $true
        }
        return $false
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $BREAK = '<br/>'
        $stringBuffer.append_1('License Id: ')
        $stringBuffer.append_1($this.getLicenseId_0())
        $stringBuffer.append_1($BREAK)
        $stringBuffer.append_1('Is Valid: ')
        $stringBuffer.appendboolean_1($this.isValid_0())
        $stringBuffer.append_1($BREAK)
        $stringBuffer.append_1('Keys: ')
        $stringBuffer.append_1($this.hashtable.toString_0())
        $stringBuffer.append_1($BREAK)
        $serverVector = $this.getServers_0()
        $size = $serverVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $nextServerString = $serverVector.get_1($index)
            $stringBuffer.append_1('Server: ')
            $stringBuffer.append_1($nextServerString)
            $stringBuffer.append_1($BREAK)
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [void] setSpecial_1($special_l) {
        $this.special = $special_l
    }
    [object] getSpecial_0() {
        return $this.special
        return $null
    }
    [object] getLicenseType_0() {
        return $this.licenseType
        return $null
    }
}


