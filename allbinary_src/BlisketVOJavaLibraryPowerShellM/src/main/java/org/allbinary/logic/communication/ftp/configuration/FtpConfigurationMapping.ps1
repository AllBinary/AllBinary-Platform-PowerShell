# Generated Code Do Not Modify
# package org.allbinary.logic.communication.ftp.configuration

class FtpConfigurationMapping : JObject {
    static [string] $jinterfaces = ' TableMappingInterface '
    [object] $ftpConfigurationInterface = $null

    [void] initFields_FtpConfigurationMapping() {
    }
    [object] jinit_FtpConfigurationMapping_1($ftpConfigurationInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_FtpConfigurationMapping()
        $this.ftpConfigurationInterface = $ftpConfigurationInterface_l
        return $this
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([FtpConfigurationData]::SERVER, $this.ftpConfigurationInterface.getServer_0())
        $hashMap.put_2([FtpConfigurationData]::USERNAME, $this.ftpConfigurationInterface.getUserName_0())
        $hashMap.put_2([FtpConfigurationData]::PASSWORD, $this.ftpConfigurationInterface.getPassword_0())
        $hashMap.put_2([FtpConfigurationData]::PATH, $this.ftpConfigurationInterface.getPath_0())
        return $hashMap
        return $null
    }
    [object] getKey_0() {
        return [FtpConfigurationData]::NAME
        return $null
    }
    [object] toVector_0() {
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $vector.add_1($this.ftpConfigurationInterface.getServer_0())
        $vector.add_1($this.ftpConfigurationInterface.getUserName_0())
        $vector.add_1($this.ftpConfigurationInterface.getPassword_0())
        $vector.add_1($this.ftpConfigurationInterface.getPath_0())
        return $vector
        return $null
    }
}


