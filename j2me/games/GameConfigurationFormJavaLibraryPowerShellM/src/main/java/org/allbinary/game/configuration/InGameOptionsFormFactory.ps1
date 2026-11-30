# Generated Code Do Not Modify
# package org.allbinary.game.configuration

class InGameOptionsFormFactory : JObject {
    [object] $logUtil = $null
    [object] $SINGLETON = $null
    static [object] $instance = $null

    static InGameOptionsFormFactory() {
        [InGameOptionsFormFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_InGameOptionsFormFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.SINGLETON = [CommandForm]::getNullCommandForm_0()
    }

    [object] jinit_InGameOptionsFormFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_InGameOptionsFormFactory()
        return $this
    }
    static [object] getInstance_0() {
        if (([JR]::eq([InGameOptionsFormFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [InGameOptionsFormFactory]::instance = [InGameOptionsFormFactory]::new().jinit_InGameOptionsFormFactory_0()
        }
        return [InGameOptionsFormFactory]::instance
        return $null
    }
    [void] init_5($commandListener, $initInterface, $title, $backgrounBasicColor, $foregroundBasicColor) {
        try {
            if (([JR]::eq($this.SINGLETON, [CommandForm]::getNullCommandForm_0()))) {
                $initInterface.init_0()
                $this.SINGLETON = [InGameOptionsForm]::new().jinit_InGameOptionsForm_4($commandListener, $title, $backgrounBasicColor, $foregroundBasicColor)
            }
        } catch {
            $jcaughtN68402 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68402, [Exception])) {
                $e = $jcaughtN68402
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.INIT, $e)
            } else {
                throw $jcaughtN68402
            }
        }
    }
    [object] get_0() {
        return $this.SINGLETON
        return $null
    }
}


