# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event

class UserEmailEventConfiguration : JObject {
    static [string] $jinterfaces = ' UserEmailEventConfigurationInterface '
    [object] $logUtil = $null
    [object] $name = $null
    [object] $eventListenerClassPath = $null

    [void] initFields_UserEmailEventConfiguration() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_UserEmailEventConfiguration_0() {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailEventConfiguration()
        $this.setName_1([StringUtil]::getInstance_0().EMPTY_STRING)
        $this.setEventListenerClassPath_1([StringUtil]::getInstance_0().EMPTY_STRING)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $this.logUtil.putF_3('New', $this, ' Constructor')
        }
        return $this
    }
    [object] jinit_UserEmailEventConfiguration_1($hashMap) {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailEventConfiguration()
        $this.setName_1($hashMap.get_1([UserEmailEventConfigurationData]::NAME))
        $this.setEventListenerClassPath_1($hashMap.get_1([UserEmailEventConfigurationData]::LISTENER_CLASSPATH))
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $this.logUtil.putF_3(('Log: ' + [JR]::str($this.log_0())), $this, ' Constructor')
        }
        return $this
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [void] setName_1($name_l) {
        $this.name = $name_l
    }
    [object] getEventListenerClassPath_0() {
        return $this.eventListenerClassPath
        return $null
    }
    [void] setEventListenerClassPath_1($eventListenerClassPath_l) {
        $this.eventListenerClassPath = $eventListenerClassPath_l
    }
    [object] log_0() {
        return (((("`nUser Email Event Log Info:" + "`nName: ") + $this.getName_0()) + "`nEventListenerClassPath: ") + [JR]::str($this.getEventListenerClassPath_0()))
        return $null
    }
}


