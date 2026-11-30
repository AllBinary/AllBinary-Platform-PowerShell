# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic

class NumberStringHudFactory : JObject {
    [object] $NULL_NUMBER_STRING_HUD = $null
    static [object] $instance = $null

    static NumberStringHudFactory() {
        [NumberStringHudFactory]::instance = [NullUtil]::getInstance_0()
    }

    [void] initFields_NumberStringHudFactory() {
        $this.NULL_NUMBER_STRING_HUD = $this.createHud_0()
    }

    [object] jinit_NumberStringHudFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_NumberStringHudFactory()
        return $this
    }
    static [object] getInstance_0() {
        if (([JR]::eq([NumberStringHudFactory]::instance, [NullUtil]::getInstance_0()))) {
            [NumberStringHudFactory]::instance = [NumberStringHudFactory]::new().jinit_NumberStringHudFactory_0()
        }
        return [NumberStringHudFactory]::instance
        return $null
    }
    [object] createHud_0() {
        try {
            return [NumberStringHud]::new().jinit_NumberStringHud_6([StringUtil]::getInstance_0().EMPTY_STRING, 9, [BasicHudFactory]::getInstance_0().ABSOLUTE, 1, 0, [BasicColorFactory]::getInstance_0().NULL_COLOR)
        } catch {
            $jcaughtN68178 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68178, [Exception])) {
                $e = $jcaughtN68178
            $logUtil = [LogUtil]::getInstance_0()
            $commonStrings = [CommonStrings]::getInstance_0()
            $logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.CONSTRUCTOR, $e)
            throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
            } else {
                throw $jcaughtN68178
            }
        }
        return $null
    }
}


