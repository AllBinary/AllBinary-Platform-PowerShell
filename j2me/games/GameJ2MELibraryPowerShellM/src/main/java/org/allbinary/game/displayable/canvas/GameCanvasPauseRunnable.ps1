# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class GameCanvasPauseRunnable : GameRunnable {
    [object] $logUtil = $null
    [object] $allBinaryGameCanvas = $null

    [void] initFields_GameCanvasPauseRunnable() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_GameCanvasPauseRunnable_1($allBinaryGameCanvas_l) {
        $this.jinit_GameRunnable_0()
        $this.initFields_GameCanvasPauseRunnable()
        $this.allBinaryGameCanvas = $allBinaryGameCanvas_l
        return $this
    }
    [void] run_0() {
    }
    [void] processLoopSleep_0() {
        try {
            $features = [Features]::getInstance_0()
            $isOpenGL = $features.isDefault_1([OpenGLFeatureFactory]::getInstance_0().OPENGL)
            if ($isOpenGL) {
                $this.allBinaryGameCanvas.processSleep_0()
            }
        } catch {
            $jcaughtN74494 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74494, [Exception])) {
                $e = $jcaughtN74494
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
            } else {
                throw $jcaughtN74494
            }
        }
    }
}


