# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class AbeClientInformationData : JObject {
    [object] $KEY = $null
    [object] $NAME = $null
    [object] $VERSION = $null
    [object] $SPECIALNAME = $null
    [object] $LICENSEID = $null
    [object] $LICENSE_TYPE = $null
    [object] $PREVIOUSLICENSEID = $null
    [object] $OSNAME = $null
    [object] $OSARCH = $null
    [object] $OSVERSION = $null
    [object] $OS = $null
    [object] $HARDWARE = $null
    [object] $LICENSESERVERS = $null
    [object] $NEWLICENSE = $null
    [object] $ISNEW = $null
    [object] $SPECIAL = $null
    static [object] $instance = $null

    static AbeClientInformationData() {
        [AbeClientInformationData]::instance = [AbeClientInformationData]::new().jinit_AbeClientInformationData_0()
    }

    [void] initFields_AbeClientInformationData() {
        $this.KEY = 'KEY'
        $this.NAME = 'NAME'
        $this.VERSION = 'VERSION'
        $this.SPECIALNAME = 'SPECIALNAME'
        $this.LICENSEID = 'LICENSEID'
        $this.LICENSE_TYPE = 'LICENSETYPE'
        $this.PREVIOUSLICENSEID = 'PREVIOUSLICENSEID'
        $this.OSNAME = 'OSNAME'
        $this.OSARCH = 'OSARCH'
        $this.OSVERSION = 'OSVERSION'
        $this.OS = 'OS'
        $this.HARDWARE = 'HARDWARE'
        $this.LICENSESERVERS = 'LICENSESERVERS'
        $this.NEWLICENSE = 'NEWLICENSE'
        $this.ISNEW = 'ISNEW'
        $this.SPECIAL = 'SPECIAL'
    }
    static [object] getInstance_0() {
        return [AbeClientInformationData]::instance
        return $null
    }
    [object] jinit_AbeClientInformationData_0() {
        $this.jinit_JObject_0()
        $this.initFields_AbeClientInformationData()
        return $this
    }
}


