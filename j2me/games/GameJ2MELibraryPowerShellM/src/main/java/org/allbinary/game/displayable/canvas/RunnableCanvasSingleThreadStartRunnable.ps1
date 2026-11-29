# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class RunnableCanvasSingleThreadStartRunnable : GameRunnable {
    [object] $logUtil = $null
    [object] $runnableCanvas = $null

    [void] initFields_RunnableCanvasSingleThreadStartRunnable() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_RunnableCanvasSingleThreadStartRunnable_1($demoCanvas) {
        $this.jinit_GameRunnable_0()
        $this.initFields_RunnableCanvasSingleThreadStartRunnable()
        $this.runnableCanvas = $demoCanvas
        return $this
    }
    [void] run_0() {
        try {
            $this.runnableCanvas.run_0()
        } catch {
            $jcaughtN76031 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76031, [Exception])) {
                $e = $jcaughtN76031
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
            } else {
                throw $jcaughtN76031
            }
        }
    }
    [void] processLoopSleep_0() {
        $this.runnableCanvas.processLoopSleep_0()
    }
}


