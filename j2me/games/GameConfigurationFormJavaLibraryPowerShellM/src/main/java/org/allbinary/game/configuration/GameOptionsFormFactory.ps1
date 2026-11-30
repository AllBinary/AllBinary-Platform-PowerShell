# Generated Code Do Not Modify
# package org.allbinary.game.configuration

class GameOptionsFormFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static GameOptionsFormFactory() {
        [GameOptionsFormFactory]::instance = [GameOptionsFormFactory]::new().jinit_GameOptionsFormFactory_0()
    }

    [void] initFields_GameOptionsFormFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_GameOptionsFormFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameOptionsFormFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [GameOptionsFormFactory]::instance
        return $null
    }
    [object] init_4($commandListener, $title, $backgrounBasicColor, $foregroundBasicColor) {
        try {
            return [GameOptionsForm]::new().jinit_GameOptionsForm_4($commandListener, $title, $backgrounBasicColor, $foregroundBasicColor)
        } catch {
            $jcaughtN68010 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68010, [Exception])) {
                $e = $jcaughtN68010
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.INIT, $e)
            return [CommandForm]::getNullCommandForm_0()
            } else {
                throw $jcaughtN68010
            }
        }
        return $null
    }
}


