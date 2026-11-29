# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.notification

class GameNotification : JObject {
    [object] $stringList = $null
    [object] $timeList = $null
    [object] $colorList = $null
    static [object] $NULL_GAME_NOTIFICATION_EVENT = $null

    static GameNotification() {
        [GameNotification]::NULL_GAME_NOTIFICATION_EVENT = [GameNotificationEvent]::new().jinit_GameNotificationEvent_5([NullUtil]::getInstance_0().NULL_OBJECT, [StringUtil]::getInstance_0().EMPTY_STRING, 0, [BasicColorFactory]::getInstance_0().RED, [BooleanFactory]::getInstance_0().FALSE)
    }

    [void] initFields_GameNotification() {
        $this.stringList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.timeList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.colorList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [object] jinit_GameNotification_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameNotification()
        return $this
    }
    [void] add_3($string, $seconds, $basicColor) {
        if ((-not $this.stringList.contains_1($string))) {
            $this.stringList.add_1($string)
            $this.timeList.add_1($seconds)
            $this.colorList.add_1($basicColor)
        }
    }
    [void] clear_0() {
        $this.stringList.clear_0()
        $this.timeList.clear_0()
        $this.colorList.clear_0()
    }
    [object] getSize_0() {
        return $this.stringList.size_0()
        return $null
    }
}


