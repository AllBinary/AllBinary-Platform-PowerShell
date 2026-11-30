# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class DemoGameStartupRunnable : ABRunnable {
    [object] $logUtil = $null
    [object] $demoCanvas = $null
    static [object] $TYPE = 4

    [void] initFields_DemoGameStartupRunnable() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_DemoGameStartupRunnable_1($demoCanvas_l) {
        $this.jinit_ABRunnable_0()
        $this.initFields_DemoGameStartupRunnable()
        $this.demoCanvas = $demoCanvas_l
        return $this
    }
    [void] run_0() {
        try {
            $this.setRunning_1($true)
            $this.demoCanvas.stopGameDemo_0()
            $this.demoCanvas.create_0()
            $this.demoCanvas.start_0()
            $this.setRunning_1($false)
        } catch {
            $jcaughtN74759 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74759, [Exception])) {
                $e = $jcaughtN74759
            $this.setRunning_1($false)
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
            } else {
                throw $jcaughtN74759
            }
        }
    }
    [object] getType_0() {
        return [DemoGameStartupRunnable]::TYPE
        return $null
    }
}


