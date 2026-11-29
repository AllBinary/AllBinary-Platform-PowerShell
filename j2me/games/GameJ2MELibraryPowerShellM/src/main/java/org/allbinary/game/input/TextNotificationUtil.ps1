# Generated Code Do Not Modify
# package org.allbinary.game.input

class TextNotificationUtil : JObject {
    [object] $TWO = $null
    [object] $FALSE = $null
    [object] $gameNotificationEventHandler = $null
    static [object] $instance = $null

    static TextNotificationUtil() {
        [TextNotificationUtil]::instance = [TextNotificationUtil]::new().jinit_TextNotificationUtil_0()
    }

    [void] initFields_TextNotificationUtil() {
        $this.TWO = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(2)
        $this.FALSE = [BooleanFactory]::getInstance_0().FALSE
        $this.gameNotificationEventHandler = [GameNotificationEventHandler]::getInstance_0()
    }

    [object] jinit_TextNotificationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_TextNotificationUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [TextNotificationUtil]::instance
        return $null
    }
    [void] fireError_1($message) {
        [PrimaryPlayerQueueFactory]::getInstance_0().add_1([ErrorSound]::getInstance_0())
        $this.fire_1($message)
    }
    [void] fireNew_1($message) {
        [PrimaryPlayerQueueFactory]::getInstance_0().add_1([SelectSound]::getInstance_0())
        $this.fire_1($message)
    }
    [void] fireSuccess_1($message) {
        [PrimaryPlayerQueueFactory]::getInstance_0().add_1([SelectSound]::getInstance_0())
        $this.fire_1($message)
    }
    [void] fire_1($message) {
        $gameNotificationEvent = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5($this, $message, $this.TWO, [BasicColorFactory]::getInstance_0().RED, $this.FALSE)
        $this.gameNotificationEventHandler.fireEvent_1($gameNotificationEvent)
    }
}


