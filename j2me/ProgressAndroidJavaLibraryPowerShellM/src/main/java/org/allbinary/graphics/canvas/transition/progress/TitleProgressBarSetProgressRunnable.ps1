# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress

class TitleProgressBarSetProgressRunnable : ProgressRunnable {
    [object] $logUtil = $null

    [void] initFields_TitleProgressBarSetProgressRunnable() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TitleProgressBarSetProgressRunnable_2($midletActivity_l, $progressCanvas_l) {
        $this.jinit_ProgressRunnable_2($midletActivity_l, $progressCanvas_l)
        $this.initFields_TitleProgressBarSetProgressRunnable()
        return $this
    }
    [void] run_0() {
        try {
            $this.midletActivity.onSetProgress_2([JR]::d2i($this.progressCanvas.getValue_0()), $this.progressCanvas.getText_0())
        } catch {
            $jcaughtN79347 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN79347, [Exception])) {
                $e = $jcaughtN79347
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
            } else {
                throw $jcaughtN79347
            }
        }
    }
}


