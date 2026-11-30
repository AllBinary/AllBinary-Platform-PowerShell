# Generated Code Do Not Modify
# package org.allbinary.game.displayable

class RepaintRunnable : ARunnable {
    [object] $canvas = $null

    [void] initFields_RepaintRunnable() {
    }
    [object] jinit_RepaintRunnable_1($canvas_l) {
        $this.jinit_ARunnable_0()
        $this.initFields_RepaintRunnable()
        $this.canvas = $canvas_l
        return $this
    }
    [void] run_0() {
        try {
            $this.canvas.repaint_0()
            [DisplayInfoSingleton]::getInstance_0().process_0()
        } catch {
            $jcaughtN68137 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68137, [Exception])) {
                $e = $jcaughtN68137
            $commonStrings = [CommonStrings]::getInstance_0()
            $logUtil = [LogUtil]::getInstance_0()
            $logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
            } else {
                throw $jcaughtN68137
            }
        }
    }
}


