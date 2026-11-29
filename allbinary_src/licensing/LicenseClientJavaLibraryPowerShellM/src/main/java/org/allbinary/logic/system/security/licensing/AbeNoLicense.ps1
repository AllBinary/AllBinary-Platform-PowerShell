# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class AbeNoLicense : JObject {
    static [string] $jinterfaces = ' AbeLicenseInterface '
    [object] $serverVector = $null
    static [object] $abeNoLicense = $null

    static AbeNoLicense() {
        [AbeNoLicense]::abeNoLicense = [AbeNoLicense]::new().jinit_AbeNoLicense_0()
    }

    [void] initFields_AbeNoLicense() {
        $this.serverVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_AbeNoLicense_0() {
        $this.jinit_JObject_0()
        $this.initFields_AbeNoLicense()
        return $this
    }
    static [object] getInstance_0() {
        return [AbeNoLicense]::abeNoLicense
        return $null
    }
    [object] hasKey_0() {
        return $false
        return $null
    }
    [object] getKey_1($keyName) {
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
    [object] getLicenseId_0() {
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
    [object] getSpecial_0() {
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
    [object] getServers_0() {
        return $this.serverVector
        return $null
    }
    [object] isValid_0() {
        return $false
        return $null
    }
    [object] getLicenseType_0() {
        return [LicenseTypeFactory]::getInstance_0().UNKNOWN
        return $null
    }
}


