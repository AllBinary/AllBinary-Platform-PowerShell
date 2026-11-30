# Generated Code Do Not Modify
# package org.allbinary.game.midlet

class CreateGameRunnable : JObject {
    static [string] $jinterfaces = ' Runnable '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $demoGameMidlet = $null
    [object] $hashtable = $null
    [object] $startGameMidletEvent = $null

    [void] initFields_CreateGameRunnable() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_CreateGameRunnable_2($demoGameMidlet_l, $hashtable_l) {
        $this.jinit_JObject_0()
        $this.initFields_CreateGameRunnable()
        $this.demoGameMidlet = $demoGameMidlet_l
        $this.hashtable = $hashtable_l
        $this.startGameMidletEvent = [DemoGameMidletEvent]::new().jinit_DemoGameMidletEvent_2($this, [DemoGameMidletStateFactory]::getInstance_0().START_GAME)
        return $this
    }
    [void] run_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START_RUNNABLE, $this, $this.commonStrings.RUN)
            $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
            $this.demoGameMidlet.commandAction_2([MyCommandsFactory]::getInstance_0().SET_DISPLAYABLE, $progressCanvas)
            $this.demoGameMidlet.stopGameCanvasRunnableInterface_0()
            $this.demoGameMidlet.setGameCanvasRunnableInterface_1($this.demoGameMidlet.createGameCanvasRunnableInterface_0())
            $this.demoGameMidlet.getGameCanvasRunnableInterface_0().setLoadStateHashtable_1($this.hashtable)
            $this.demoGameMidlet.startGameCanvasRunnableInterface_0()
            [DemoGameMidletEventHandler]::getInstance_0().fireEvent_1($this.startGameMidletEvent)
            $this.logUtil.putF_3($this.commonStrings.END_RUNNABLE, $this, $this.commonStrings.RUN)
        } catch {
            $jcaughtN73783 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73783, [Exception])) {
                $e = $jcaughtN73783
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
            } else {
                throw $jcaughtN73783
            }
        }
    }
}


