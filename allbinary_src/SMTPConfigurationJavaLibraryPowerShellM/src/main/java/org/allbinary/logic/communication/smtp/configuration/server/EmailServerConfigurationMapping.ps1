# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.server

class EmailServerConfigurationMapping : JObject {
    static [string] $jinterfaces = ' TableMappingInterface '
    [object] $emailServerConfigurationInterface = $null

    [void] initFields_EmailServerConfigurationMapping() {
    }
    [object] jinit_EmailServerConfigurationMapping_1($emailServerConfigurationInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_EmailServerConfigurationMapping()
        $this.emailServerConfigurationInterface = $emailServerConfigurationInterface_l
        return $this
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([EmailServerConfigurationData]::SERVER, $this.emailServerConfigurationInterface.getSmtpServer_0())
        $hashMap.put_2([EmailServerConfigurationData]::ACCOUNT, $this.emailServerConfigurationInterface.getAccountName_0())
        $hashMap.put_2([EmailServerConfigurationData]::PASSWORD, $this.emailServerConfigurationInterface.getPassword_0())
        return $hashMap
        return $null
    }
    [object] getKey_0() {
        return [EmailServerConfigurationData]::NAME
        return $null
    }
    [object] toVector_0() {
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $vector.add_1($this.emailServerConfigurationInterface.getSmtpServer_0())
        return $vector
        return $null
    }
}


