# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.notification

class GameNotificationHud : BasicHud {
    static [string] $jinterfaces = ' GameNotificationListenerInterface '
    [object] $METHOD_NAME = $null
    [object] $lastGameNotificationEvent = $null
    static [object] $NULL_GAME_NOTIFICATION = $null

    static GameNotificationHud() {
        [GameNotificationHud]::NULL_GAME_NOTIFICATION = [GameNotificationHud]::new().jinit_GameNotificationHud_4([BasicHudFactory]::getInstance_0().TOPCENTER, [BasicHudFactory]::getInstance_0().HORIZONTAL, 0, [BasicColorFactory]::getInstance_0().RED)
    }

    [void] initFields_GameNotificationHud() {
        $this.METHOD_NAME = 'onGameNotificationEvent'
        $this.lastGameNotificationEvent = [GameNotification]::NULL_GAME_NOTIFICATION_EVENT
    }
    [object] jinit_GameNotificationHud_4($location_l, $direction_l, $bufferZone_l, $basicColor_l) {
        $this.jinit_BasicHud_4($location_l, $direction_l, $bufferZone_l, $basicColor_l)
        $this.initFields_GameNotificationHud()
        return $this
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onGameNotificationEvent_1($gameNotificationEvent) {
        if ((-not [JR]::eq($this.lastGameNotificationEvent, $gameNotificationEvent))) {
            $this.lastGameNotificationEvent = $gameNotificationEvent
            $this.logUtil.putF_3($gameNotificationEvent.getString_0(), $this, $this.METHOD_NAME)
        }
        $this.add_4($gameNotificationEvent.getString_0(), $gameNotificationEvent.getSeconds_0(), $gameNotificationEvent.getBasicColorP_0(), $gameNotificationEvent.getPermanent_0())
    }
    [void] add_4($string, $seconds, $basicColor_l, $permanent) {
    }
    [void] processTick_0() {
    }
    [void] paint_1($graphics) {
    }
    [void] clear_0() {
    }
}


