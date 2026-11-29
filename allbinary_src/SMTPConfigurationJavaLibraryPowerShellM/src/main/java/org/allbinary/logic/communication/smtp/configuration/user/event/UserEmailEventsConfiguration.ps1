# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event

class UserEmailEventsConfiguration : JObject {
    static [string] $jinterfaces = ' UserEmailEventsConfigurationInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $emailEventHashMap = $null

    [void] initFields_UserEmailEventsConfiguration() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_UserEmailEventsConfiguration_0() {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailEventsConfiguration()
        $this.init_0()
        return $this
    }
    [object] jinit_UserEmailEventsConfiguration_1($hashMap) {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailEventsConfiguration()
        $this.init_0()
        return $this
    }
    [void] init_0() {
        $this.emailEventHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $this.logUtil.putF_3($this.commonStrings.CONSTRUCTOR, $this, ' Constructor')
        }
    }
    [object] getEventConfigurationHashMap_0() {
        return $this.emailEventHashMap
        return $null
    }
    [void] addUserEmailEventConfiguration_1($userEmailEventConfigurationInterface) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $this.logUtil.putF_3(('Adding: ' + $userEmailEventConfigurationInterface.log_0()), $this, 'addUserEmailEventConfiguration')
        }
        $this.emailEventHashMap.put_2($userEmailEventConfigurationInterface.getName_0(), $userEmailEventConfigurationInterface)
    }
    [object] getEventListener_3($abeClientInformation, $userEmailEventNameData, $userInterface) {
        $userEmailEventConfigurationInterface = $this.emailEventHashMap.get_1($userEmailEventNameData.toString_0())
        return [UserEmailEventListenerFactory]::getInstance_3($abeClientInformation, $userEmailEventConfigurationInterface, $userInterface)
        return $null
    }
}


