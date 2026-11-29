# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress

class DismissTitleProgressBarRunnable : ProgressRunnable {
    [object] $logUtil = $null
    [object] $ZOOM_OUT_AND_IN = $null

    [void] initFields_DismissTitleProgressBarRunnable() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.ZOOM_OUT_AND_IN = [int[]]@([TransistionTypes]::getInstance_0().ZOOM_OUT, [TransistionTypes]::getInstance_0().ZOOM_IN)
    }
    [object] jinit_DismissTitleProgressBarRunnable_2($midletActivity_l, $progressCanvas_l) {
        $this.jinit_ProgressRunnable_2($midletActivity_l, $progressCanvas_l)
        $this.initFields_DismissTitleProgressBarRunnable()
        return $this
    }
    [void] run_0() {
        try {
            $this.midletActivity.onDismissProgress_1($this.ZOOM_OUT_AND_IN)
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


