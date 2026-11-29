# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class LockedFeatureNotificationUtil : JObject {
    [object] $gameNotificationEvent = $null
    static [object] $instance = $null

    static LockedFeatureNotificationUtil() {
        [LockedFeatureNotificationUtil]::instance = [LockedFeatureNotificationUtil]::new().jinit_LockedFeatureNotificationUtil_0()
    }

    [void] initFields_LockedFeatureNotificationUtil() {
        $this.gameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, [LicenseStrings]::getInstance_0().LOCKED, [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(3), [BasicColorFactory]::getInstance_0().RED, [BooleanFactory]::getInstance_0().FALSE)
    }

    [object] jinit_LockedFeatureNotificationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_LockedFeatureNotificationUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [LockedFeatureNotificationUtil]::instance
        return $null
    }
    [void] fire_0() {
        [PrimaryPlayerQueueFactory]::getInstance_0().add_1([ErrorSound]::getInstance_0())
        [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.gameNotificationEvent)
    }
    [void] fireWithColor_1($basicColor) {
        [PrimaryPlayerQueueFactory]::getInstance_0().add_1([ErrorSound]::getInstance_0())
        $this.gameNotificationEvent.setBasicColorP_1($basicColor)
        [GameNotificationEventHandler]::getInstance_0().fireEvent_1($this.gameNotificationEvent)
    }
}


