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
            $jcaughtN81941 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81941, [Exception])) {
                $e = $jcaughtN81941
            $this.setRunning_1($false)
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
            } else {
                throw $jcaughtN81941
            }
        }
    }
    [object] getType_0() {
        return [DemoGameStartupRunnable]::TYPE
        return $null
    }
}


