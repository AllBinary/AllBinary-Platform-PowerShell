# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress

class TitleProgressBarPortionSetProgressRunnable : ProgressRunnable {
    [object] $logUtil = $null

    [void] initFields_TitleProgressBarPortionSetProgressRunnable() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TitleProgressBarPortionSetProgressRunnable_2($midletActivity_l, $progressCanvas_l) {
        $this.jinit_ProgressRunnable_2($midletActivity_l, $progressCanvas_l)
        $this.initFields_TitleProgressBarPortionSetProgressRunnable()
        return $this
    }
    [void] run_0() {
        try {
            $progressCanvas_l = $this.progressCanvas
            $this.midletActivity.onSetProgress_2([JR]::d2i(([JR]::f32($this.progressCanvas.getValue_0() + [JR]::f32($this.progressCanvas.getMaxValue_0() / [JR]::f32($progressCanvas_l.getPortion_0()))))), $this.progressCanvas.getText_0())
        } catch {
            $jcaughtN80437 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80437, [Exception])) {
                $e = $jcaughtN80437
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
            } else {
                throw $jcaughtN80437
            }
        }
    }
}


