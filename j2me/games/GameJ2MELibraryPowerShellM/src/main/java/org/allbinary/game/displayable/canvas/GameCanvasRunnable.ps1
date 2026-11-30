# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class GameCanvasRunnable : GameRunnable {
    [object] $logUtil = $null
    [object] $gameTickDisplayInfoSingleton = $null
    [object] $allBinaryGameCanvas = $null
    [object] $gameTickTimeDelayHelper = $null

    [void] initFields_GameCanvasRunnable() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.gameTickDisplayInfoSingleton = [GameTickDisplayInfoSingleton]::getInstance_0()
        $this.gameTickTimeDelayHelper = [GameTickTimeDelayHelperFactory]::getInstance_0()
    }
    [object] jinit_GameCanvasRunnable_1($allBinaryGameCanvas_l) {
        $this.jinit_GameRunnable_0()
        $this.initFields_GameCanvasRunnable()
        $this.allBinaryGameCanvas = $allBinaryGameCanvas_l
        return $this
    }
    [void] run_0() {
        try {
            $this.allBinaryGameCanvas.getLoopTimeHelperP_0().setStartTime_1($this.gameTickTimeDelayHelper.setStartTime_0())
            $this.gameTickDisplayInfoSingleton.update_0()
            $this.allBinaryGameCanvas.processGame_0()
        } catch {
            $jcaughtN74410 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74410, [Exception])) {
                $e = $jcaughtN74410
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
            } else {
                throw $jcaughtN74410
            }
        }
    }
    [void] processLoopSleep_0() {
        $this.allBinaryGameCanvas.processLoopSleep_0()
    }
}


