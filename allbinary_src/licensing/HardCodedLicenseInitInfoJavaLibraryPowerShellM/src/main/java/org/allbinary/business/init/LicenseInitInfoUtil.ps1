# Generated Code Do Not Modify
# package org.allbinary.business.init

class LicenseInitInfoUtil : JObject {
    [object] $INITFILENAME = $null
    [object] $ABOUT = $null
    [object] $PRIVACY_POLICY = $null
    [object] $OFFICIAL_ALLBINARY_SERVICES_SERVER = $null
    static [object] $instance = $null

    static LicenseInitInfoUtil() {
        [LicenseInitInfoUtil]::instance = [LicenseInitInfoUtil]::new().jinit_LicenseInitInfoUtil_0()
    }

    [void] initFields_LicenseInitInfoUtil() {
        $this.INITFILENAME = 'licenseinitdata.dat'
        $this.ABOUT = 'about'
        $this.PRIVACY_POLICY = 'privacy_policy'
        $this.OFFICIAL_ALLBINARY_SERVICES_SERVER = 'https://services.allbinary.com/LicServ/serverssl.php'
    }
    static [object] getInstance_0() {
        return [LicenseInitInfoUtil]::instance
        return $null
    }
    [void] setFilePath_1($filePath) {
    }
    [object] jinit_LicenseInitInfoUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_LicenseInitInfoUtil()
        return $this
    }
    [void] write_1($initData) {
    }
    [object] read_0() {
        return $this.readAgain_1(0)
        return $null
    }
    [object] readAgain_1($initializeCounter) {
        $licenseInitInfo = [LicenseInitInfo]::new().jinit_LicenseInitInfo_0()
        $licenseInitInfo.clearServers_0()
        $licenseInitInfo.addServer_1($this.OFFICIAL_ALLBINARY_SERVICES_SERVER)
        return $licenseInitInfo
        return $null
    }
}


