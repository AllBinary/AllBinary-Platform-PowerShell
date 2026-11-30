# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.notification

class NoGameNotificationHudSingleton : JObject {
    [object] $logUtil = $null
    [object] $gameNotificationHud = $null
    static [object] $instance = $null

    static NoGameNotificationHudSingleton() {
        [NoGameNotificationHudSingleton]::instance = [NoGameNotificationHudSingleton]::new().jinit_NoGameNotificationHudSingleton_0()
    }

    [void] initFields_NoGameNotificationHudSingleton() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.gameNotificationHud = [GameNotificationHud]::NULL_GAME_NOTIFICATION
    }
    static [object] getInstance_0() {
        return [NoGameNotificationHudSingleton]::instance
        return $null
    }
    [object] jinit_NoGameNotificationHudSingleton_0() {
        $this.jinit_JObject_0()
        $this.initFields_NoGameNotificationHudSingleton()
        try {
            $basicHudFactory = [BasicHudFactory]::getInstance_0()
            $this.gameNotificationHud = [NoGameGameNotificationHud]::new().jinit_NoGameGameNotificationHud_0()
        } catch {
            $jcaughtN67992 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67992, [Exception])) {
                $e = $jcaughtN67992
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.CONSTRUCTOR, $e)
            } else {
                throw $jcaughtN67992
            }
        }
        return $this
    }
    [object] getGameNotificationHud_0() {
        return $this.gameNotificationHud
        return $null
    }
}


