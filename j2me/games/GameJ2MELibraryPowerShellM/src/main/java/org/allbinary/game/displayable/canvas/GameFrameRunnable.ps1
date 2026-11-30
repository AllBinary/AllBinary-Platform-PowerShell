# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class GameFrameRunnable : GameRunnable {
    [object] $logUtil = $null
    [object] $gameTickDisplayInfoSingleton = $null
    [object] $allBinaryGameCanvas = $null
    [object] $gameTickTimeDelayHelper = $null

    [void] initFields_GameFrameRunnable() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.gameTickDisplayInfoSingleton = [GameTickDisplayInfoSingleton]::getInstance_0()
        $this.gameTickTimeDelayHelper = [GameTickTimeDelayHelperFactory]::getInstance_0()
    }
    [object] jinit_GameFrameRunnable_1($allBinaryGameCanvas_l) {
        $this.jinit_GameRunnable_0()
        $this.initFields_GameFrameRunnable()
        $this.allBinaryGameCanvas = $allBinaryGameCanvas_l
        return $this
    }
    [void] run_0() {
        try {
            $allBinaryGameCanvas_l = $this.allBinaryGameCanvas
            $allBinaryGameCanvas_l.getLoopTimeHelperP_0().setStartTime_1($this.gameTickTimeDelayHelper.setStartTime_0())
            $this.gameTickDisplayInfoSingleton.update_0()
            $allBinaryGameCanvas_l.processGame_0()
            if (((-not $allBinaryGameCanvas_l.isRunning_0()) -or $allBinaryGameCanvas_l.isPaused_0())) {
                $allBinaryGameCanvas_l.notifyDonePainting_0()
            }
        } catch {
            $jcaughtN74447 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74447, [Exception])) {
                $e = $jcaughtN74447
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
            } else {
                throw $jcaughtN74447
            }
        }
    }
}


