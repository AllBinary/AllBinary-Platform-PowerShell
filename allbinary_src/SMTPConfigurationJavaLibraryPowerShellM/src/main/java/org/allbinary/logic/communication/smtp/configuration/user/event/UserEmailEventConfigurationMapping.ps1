# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event

class UserEmailEventConfigurationMapping : JObject {
    static [string] $jinterfaces = ' TableMappingInterface '
    [object] $userEmailEventConfigurationInterface = $null

    [void] initFields_UserEmailEventConfigurationMapping() {
    }
    [object] jinit_UserEmailEventConfigurationMapping_1($userEmailEventConfigurationInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailEventConfigurationMapping()
        $this.userEmailEventConfigurationInterface = $userEmailEventConfigurationInterface_l
        return $this
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([UserEmailEventConfigurationData]::NAME, $this.userEmailEventConfigurationInterface.getName_0())
        $hashMap.put_2([UserEmailEventConfigurationData]::LISTENER_CLASSPATH, $this.userEmailEventConfigurationInterface.getEventListenerClassPath_0())
        return $hashMap
        return $null
    }
    [object] getKey_0() {
        return [UserEmailEventConfigurationData]::NAME
        return $null
    }
    [object] toVector_0() {
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $vector.add_1($this.userEmailEventConfigurationInterface.getName_0())
        $vector.add_1($this.userEmailEventConfigurationInterface.getEventListenerClassPath_0())
        return $vector
        return $null
    }
}


