# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class DemoGameRunnable : GameRunnable {
    [object] $logUtil = $null
    [object] $demoCanvas = $null
    [object] $gameTickTimeDelayHelper = $null

    [void] initFields_DemoGameRunnable() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.gameTickTimeDelayHelper = [GameTickTimeDelayHelperFactory]::getInstance_0()
    }
    [object] jinit_DemoGameRunnable_1($demoCanvas_l) {
        $this.jinit_GameRunnable_0()
        $this.initFields_DemoGameRunnable()
        $this.demoCanvas = $demoCanvas_l
        return $this
    }
    [void] run_0() {
        try {
            $this.demoCanvas.getLoopTimeHelperP_0().setStartTime_1($this.gameTickTimeDelayHelper.setStartTime_0())
            $this.demoCanvas.processGame_0()
        } catch {
            $jcaughtN74938 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74938, [Exception])) {
                $e = $jcaughtN74938
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
            } else {
                throw $jcaughtN74938
            }
        }
    }
    [void] processLoopSleep_0() {
        $this.demoCanvas.processLoopSleep_0()
    }
}


