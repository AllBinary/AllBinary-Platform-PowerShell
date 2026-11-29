# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress

class LazyProgressCanvas : ProgressCanvas {

    [void] initFields_LazyProgressCanvas() {
    }
    [object] jinit_LazyProgressCanvas_3($title, $backgroundBasicColor_l, $foregroundBasicColor) {
        $this.jinit_ProgressCanvas_3($title, $backgroundBasicColor_l, $foregroundBasicColor)
        $this.initFields_LazyProgressCanvas()
        return $this
    }
    [void] start_0() {
        ([ProgressCanvas]$this).start_0()
        $this.hasPainted = $false
    }
    [void] end_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.END_METHOD_NAME)
            $this.endActual_0()
            $this.paintable = $this.GAUGE_PAINTABLE
            [ImageCacheFactory]::getInstance_0().runTask_0()
            [ImageCacheFactory]::getInstance_0().progressEnded_0()
        } catch {
            $jcaughtN79023 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN79023, [Exception])) {
                $e = $jcaughtN79023
            $this.logUtil.putF_3($this.commonStrings.EXCEPTION, $this, $this.commonStrings.END_METHOD_NAME)
            } else {
                throw $jcaughtN79023
            }
        }
    }
    [void] inGame_0() {
        $this.inGameProcessor = [Processor]::getInstance_0()
    }
    [void] endFromInitialLazyLoadingComplete_0() {
        ([ProgressCanvas]$this).endFromInitialLazyLoadingComplete_0()
        $this.paintable = [NullPaintable]::getInstance_0()
    }
    [void] endIfPaintedSinceStart_0() {
        if ((([JR]::eq($this.paintable, $this.GAUGE_PAINTABLE)) -and $this.hasPainted)) {
            $this.endFromInitialLazyLoadingComplete_0()
        }
    }
}


