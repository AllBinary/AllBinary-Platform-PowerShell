# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress

class ShowTitleProgressBarRunnable : ProgressRunnable {
    [object] $logUtil = $null
    [object] $FADE_IN_HALF = $null

    [void] initFields_ShowTitleProgressBarRunnable() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.FADE_IN_HALF = [int[]]@([TransistionTypes]::getInstance_0().FADE_IN_TO_HALF_ALPHA, [TransistionTypes]::getInstance_0().FADE_IN_FROM_HALF_ALPHA)
    }
    [object] jinit_ShowTitleProgressBarRunnable_2($midletActivity_l, $progressCanvas_l) {
        $this.jinit_ProgressRunnable_2($midletActivity_l, $progressCanvas_l)
        $this.initFields_ShowTitleProgressBarRunnable()
        return $this
    }
    [void] run_0() {
        try {
            $this.midletActivity.onShowProgress_2($false, $this.FADE_IN_HALF)
        } catch {
            $jcaughtN79536 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN79536, [Exception])) {
                $e = $jcaughtN79536
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
            } else {
                throw $jcaughtN79536
            }
        }
    }
}


