# Generated Code Do Not Modify
# package org.allbinary.game.init

class DefaultGameInitializationListener : JObject {
    static [string] $jinterfaces = ' GameInitializedListenerInterface '
    [object] $logUtil = $null
    [object] $swtJOGLProcessor = $null
    [object] $firstTime = $false

    [void] initFields_DefaultGameInitializationListener() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.swtJOGLProcessor = [SWTJOGLProcessor]::getInstance_0()
        $this.firstTime = $true
    }
    [object] jinit_DefaultGameInitializationListener_0() {
        $this.jinit_JObject_0()
        $this.initFields_DefaultGameInitializationListener()
        $gameInitializedEventHandler = [GameInitializedEventHandler]::getInstance_0()
        $gameInitializedEventHandler.removeAllListeners_0()
        $gameInitializedEventHandler.addListenerInterface_1($this)
        return $this
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onGameInitialized_1($gameInitializedEvent) {
        $ON_GAME_INITIALIZED = 'onGameInitialized'
        $commonStrings = [CommonStrings]::getInstance_0()
        try {
            $this.logUtil.putF_3($commonStrings.START, $this, $ON_GAME_INITIALIZED)
            while ((-not $this.swtJOGLProcessor.isHolderCreated_0())) {
                $this.logUtil.putF_3($commonStrings.UPDATE, $this, $ON_GAME_INITIALIZED)
                [Thread]::sleep_1(20)
            }
            [FeatureResourceInitializationUtil]::getInstance_0().init_1($gameInitializedEvent.getLevel_0())
            if ($this.firstTime) {
                $this.firstTime = $false
            } else {
                $this.swtJOGLProcessor.onSurfaceChanged_0()
            }
        } catch {
            $jcaughtN67601 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67601, [Exception])) {
                $e = $jcaughtN67601
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $ON_GAME_INITIALIZED, $e)
            } else {
                throw $jcaughtN67601
            }
        }
    }
}


