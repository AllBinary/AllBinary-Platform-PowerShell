# Generated Code Do Not Modify
# package org.allbinary.logic.communication.ftp.configuration

class FtpConfiguration : JObject {
    static [string] $jinterfaces = ' FtpConfigurationInterface '
    [object] $ftpServer = $null
    [object] $ftpPath = $null
    [object] $ftpUserName = $null
    [object] $ftpPassword = $null

    [void] initFields_FtpConfiguration() {
    }
    [object] jinit_FtpConfiguration_0() {
        $this.jinit_JObject_0()
        $this.initFields_FtpConfiguration()
        return $this
    }
    [object] jinit_FtpConfiguration_1($hashMap) {
        $this.jinit_JObject_0()
        $this.initFields_FtpConfiguration()
        $this.ftpServer = $hashMap.get_1([FtpConfigurationData]::SERVER)
        $this.ftpPath = $hashMap.get_1([FtpConfigurationData]::PATH)
        $this.ftpUserName = $hashMap.get_1([FtpConfigurationData]::USERNAME)
        $this.ftpPassword = $hashMap.get_1([FtpConfigurationData]::PASSWORD)
        return $this
    }
    [object] getServer_0() {
        return $this.ftpServer
        return $null
    }
    [object] getPath_0() {
        return $this.ftpPath
        return $null
    }
    [object] getUserName_0() {
        return $this.ftpUserName
        return $null
    }
    [object] getPassword_0() {
        return $this.ftpPassword
        return $null
    }
    [void] setServer_1($value) {
        $this.ftpServer = $value
    }
    [void] setPath_1($value) {
        $this.ftpPath = $value
    }
    [void] setUserName_1($value) {
        $this.ftpUserName = $value
    }
    [void] setPassword_1($value) {
        $this.ftpPassword = $value
    }
}


