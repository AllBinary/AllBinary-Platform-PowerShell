# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user

class UserEmailConfiguration : JObject {
    static [string] $jinterfaces = ' UserEmailConfigurationInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $userEmailEventsConfigurationInterface = $null

    [void] initFields_UserEmailConfiguration() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_UserEmailConfiguration_0() {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailConfiguration()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $this.logUtil.putF_3($this.commonStrings.CONSTRUCTOR, $this, $this.commonStrings.CONSTRUCTOR)
        }
        $this.setUserEmailEventsConfigurationInterface_1([UserEmailEventsConfiguration]::new().jinit_UserEmailEventsConfiguration_0())
        return $this
    }
    [object] jinit_UserEmailConfiguration_1($hashMap) {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailConfiguration()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $this.logUtil.putF_3($this.commonStrings.CONSTRUCTOR, $this, $this.commonStrings.CONSTRUCTOR)
        }
        $this.setUserEmailEventsConfigurationInterface_1([UserEmailEventsConfiguration]::new().jinit_UserEmailEventsConfiguration_1($hashMap))
        return $this
    }
    [object] getUserEmailEventsConfigurationInterface_0() {
        return $this.userEmailEventsConfigurationInterface
        return $null
    }
    [void] setUserEmailEventsConfigurationInterface_1($userEmailEventsConfigurationInterface_l) {
        $this.userEmailEventsConfigurationInterface = $userEmailEventsConfigurationInterface_l
    }
}


