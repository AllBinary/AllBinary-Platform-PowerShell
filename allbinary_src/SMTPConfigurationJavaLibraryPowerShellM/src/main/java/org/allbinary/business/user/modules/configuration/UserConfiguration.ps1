# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.configuration

class UserConfiguration : JObject {
    static [string] $jinterfaces = ' UserConfigurationInterface '
    [object] $userEmailConfigurationInterface = $null
    [object] $timeCreated = $null
    [object] $timeLastModified = $null

    [void] initFields_UserConfiguration() {
    }
    [object] jinit_UserConfiguration_0() {
        $this.jinit_JObject_0()
        $this.initFields_UserConfiguration()
        $this.userEmailConfigurationInterface = [UserEmailConfiguration]::new().jinit_UserEmailConfiguration_0()
        $this.timeCreated = [TimeCreated]::new().jinit_TimeCreated_1(0)
        $this.timeLastModified = [TimeLastModified]::new().jinit_TimeLastModified_1(0)
        return $this
    }
    [object] jinit_UserConfiguration_1($hashMap) {
        $this.jinit_JObject_0()
        $this.initFields_UserConfiguration()
        $this.userEmailConfigurationInterface = [UserEmailConfiguration]::new().jinit_UserEmailConfiguration_1($hashMap)
        $this.timeCreated = [TimeCreated]::new().jinit_TimeCreated_1($hashMap.get_1([EntryData]::getInstance_0().TIMECREATED))
        $this.timeLastModified = [TimeLastModified]::new().jinit_TimeLastModified_1($hashMap.get_1([EntryData]::getInstance_0().LASTMODIFIED))
        return $this
    }
    [object] getUserEmailConfigurationInterface_0() {
        return $this.userEmailConfigurationInterface
        return $null
    }
    [void] setUserEmailConfigurationInterface_1($userEmailConfigurationInterface_l) {
        $this.userEmailConfigurationInterface = $userEmailConfigurationInterface_l
    }
    [object] getTimeCreated_0() {
        return $this.timeCreated
        return $null
    }
    [object] getTimeLastModified_0() {
        return $this.timeLastModified
        return $null
    }
    [void] setTimeCreated_1($timeCreated_l) {
        $this.timeCreated = $timeCreated_l
    }
    [void] setTimeLastModified_1($timeLastModified_l) {
        $this.timeLastModified = $timeLastModified_l
    }
}


