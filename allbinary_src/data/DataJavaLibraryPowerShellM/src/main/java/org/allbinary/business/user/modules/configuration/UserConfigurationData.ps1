# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.configuration

class UserConfigurationData : JObject {
    static [object] $NAME = 'USER_CONFIGURATION_NAME'
    static [object] $UNCRYPTED_EXTENSION = $null
    static [object] $ENCRYPTED_EXTENSION = $null

    static UserConfigurationData() {
        [UserConfigurationData]::UNCRYPTED_EXTENSION = [CommonDataFileStrings]::getInstance_0().UNCRYPTED_EXTENSION
        [UserConfigurationData]::ENCRYPTED_EXTENSION = [CommonDataFileStrings]::getInstance_0().ENCRYPTED_EXTENSION
    }

    [void] initFields_UserConfigurationData() {
    }
    [object] jinit_UserConfigurationData_0() {
        $this.jinit_JObject_0()
        $this.initFields_UserConfigurationData()
        return $this
    }
}


