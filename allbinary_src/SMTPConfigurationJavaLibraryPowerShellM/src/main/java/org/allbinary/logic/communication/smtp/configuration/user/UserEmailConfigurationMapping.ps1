# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user

class UserEmailConfigurationMapping : JObject {
    static [string] $jinterfaces = ' TableMappingInterface '
    [object] $userEmailConfigurationInterface = $null

    [void] initFields_UserEmailConfigurationMapping() {
    }
    [object] jinit_UserEmailConfigurationMapping_1($userEmailConfigurationInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailConfigurationMapping()
        $this.userEmailConfigurationInterface = $userEmailConfigurationInterface_l
        return $this
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        return $hashMap
        return $null
    }
    [object] getKey_0() {
        return [UserEmailConfigurationData]::NAME
        return $null
    }
    [object] toVector_0() {
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $vector
        return $null
    }
}


