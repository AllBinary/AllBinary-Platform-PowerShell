# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class NullGameCanvas : AllBinaryGameCanvas {
    [object] $runningNull = $false
    static [object] $instance = $null
    static [object] $NO_GAME = 'No Background Game'
    static [object] $TYPE = 1

    static NullGameCanvas() {
        [NullGameCanvas]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_NullGameCanvas() {
        $this.runningNull = $true
    }
    static [object] createNull_0() {
        try {
            return [NullGameCanvas]::new().jinit_NullGameCanvas_1([AllBinaryGameLayerManager]::getNullInstance_0())
        } catch {
            $jcaughtN75851 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75851, [Exception])) {
                $e = $jcaughtN75851
            [LogUtil]::getInstance_0().put_4([CommonStrings]::getInstance_0().EXCEPTION, 'NullGameCanvas', [CommonStrings]::getInstance_0().GET_INSTANCE, $e)
            throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
            } else {
                throw $jcaughtN75851
            }
        }
        return $null
    }
    static [object] getInstance_0() {
        if (([JR]::eq([NullGameCanvas]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [NullGameCanvas]::instance = [NullGameCanvas]::createNull_0()
        }
        return [NullGameCanvas]::instance
        return $null
    }
    static [object] createCanvas_1($gameLayerManager_l) {
        $nullGameCanvas = [NullGameCanvas]::new().jinit_NullGameCanvas_1($gameLayerManager_l)
        $nullGameCanvas.setInitialized_1($true)
        $nullGameCanvas.setTitle_1([NullGameCanvas]::NO_GAME)
        return $nullGameCanvas
        return $null
    }
    [object] jinit_NullGameCanvas_1($gameLayerManager_l) {
        $this.jinit_AllBinaryGameCanvas_5([NullCommandListener]::NULL_COMMAND_LISTENER, $gameLayerManager_l, [NoHighScoresFactory]::getInstance_0(), [BasicBuildGameInitializerFactory]::NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY, $false)
        $this.initFields_NullGameCanvas()
        ([AllBinaryGameCanvas]$this).setWait_1(1200)
        return $this
    }
    [object] isGameOver_0() {
        return $false
        return $null
    }
    [void] setRunning_1($running_l) {
        $this.runningNull = $running_l
    }
    [object] isRunning_0() {
        return $this.runningNull
        return $null
    }
    [void] pause_0() {
        $this.setPaused_1($true)
    }
    [void] unPause_0() {
        $this.setPaused_1($false)
    }
    [void] initCommands_1($cmdListener) {
        $this.removeAllCommands_0()
        $this.setCommandListener_1($cmdListener)
    }
    [void] buildGameInit_1($isProgress) {
    }
    [void] draw_1($graphics) {
    }
    [void] run_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START_RUNNABLE, $this, $this.commonStrings.RUN)
            $this.logUtil.putF_3($this.commonStrings.END_RUNNABLE, $this, $this.commonStrings.RUN)
        } catch {
            $jcaughtN77261 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77261, [Exception])) {
                $e = $jcaughtN77261
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
            } else {
                throw $jcaughtN77261
            }
        }
    }
    [object] getType_0() {
        return [NullGameCanvas]::TYPE
        return $null
    }
}


