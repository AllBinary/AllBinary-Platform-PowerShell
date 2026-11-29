# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event

class UserEmailEventsConfigurationMapping : JObject {
    static [string] $jinterfaces = ' TableMappingInterface '
    [object] $userEmailEventsConfigurationInterface = $null

    [void] initFields_UserEmailEventsConfigurationMapping() {
    }
    [object] jinit_UserEmailEventsConfigurationMapping_1($userEmailEventsConfigurationInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailEventsConfigurationMapping()
        $this.userEmailEventsConfigurationInterface = $userEmailEventsConfigurationInterface_l
        return $this
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        return $hashMap
        return $null
    }
    [object] getKey_0() {
        return [UserEmailEventsConfigurationData]::NAME
        return $null
    }
    [object] toVector_0() {
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $vector
        return $null
    }
}


