# Generated Code Do Not Modify
# package org.allbinary.game.midlet

class DemoRunnable : JObject {
    static [string] $jinterfaces = ' Runnable '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $demoGameMidlet = $null
    [object] $startDemoGameMidletEvent = $null

    [void] initFields_DemoRunnable() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_DemoRunnable_1($demoGameMidlet_l) {
        $this.jinit_JObject_0()
        $this.initFields_DemoRunnable()
        $this.demoGameMidlet = $demoGameMidlet_l
        $this.startDemoGameMidletEvent = [DemoGameMidletEvent]::new().jinit_DemoGameMidletEvent_2($this.demoGameMidlet, [DemoGameMidletStateFactory]::getInstance_0().START_DEMO)
        return $this
    }
    [void] run_0() {
        try {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().START_LABEL).append_1('GameCanvasRunnableInterface').toString_0(), $this, $this.commonStrings.RUN)
            $this.demoGameMidlet.commandAction_2([MyCommandsFactory]::getInstance_0().SET_DISPLAYABLE, [ProgressCanvasFactory]::getInstance_0())
            $this.demoGameMidlet.setGameCanvasRunnableInterface_1($this.demoGameMidlet.createDemoGameCanvasRunnableInterface_0())
            $this.demoGameMidlet.demoSetup_0()
            [DemoGameMidletEventHandler]::getInstance_0().fireEvent_1($this.startDemoGameMidletEvent)
            $this.demoGameMidlet.startGameCanvasRunnableInterface_0()
            $this.demoGameMidlet.postDemoSetup_0()
            $this.logUtil.putF_3($this.commonStrings.END_RUNNABLE, $this, $this.commonStrings.RUN)
        } catch {
            $jcaughtN72362 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72362, [Exception])) {
                $e = $jcaughtN72362
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
            } else {
                throw $jcaughtN72362
            }
        }
    }
}


