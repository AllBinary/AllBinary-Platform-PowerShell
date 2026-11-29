# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class SaveHighScoreRunnable : JObject {
    static [string] $jinterfaces = ' Runnable '
    [object] $progressCanvas = $null
    [object] $isLast = $false
    [object] $textBox = $null

    [void] initFields_SaveHighScoreRunnable() {
        $this.progressCanvas = [ProgressCanvasFactory]::getInstance_0()
    }
    [object] jinit_SaveHighScoreRunnable_2($isLast_l, $textBox_l) {
        $this.jinit_JObject_0()
        $this.initFields_SaveHighScoreRunnable()
        $this.isLast = $isLast_l
        $this.textBox = $textBox_l
        return $this
    }
    [void] run_0() {
        $logUtil = [LogUtil]::getInstance_0()
        try {
            if ($this.isLast) {
                $this.textBox.submit_0()
            } else {
                $this.textBox.saveHighScore_0()
            }
        } catch {
            $jcaughtN82649 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN82649, [Exception])) {
                $e = $jcaughtN82649
            $commonStrings = [CommonStrings]::getInstance_0()
            $logUtil.put_4($commonStrings.EXCEPTION, $this, 'run', $e)
            $this.progressCanvas.end_0()
            } else {
                throw $jcaughtN82649
            }
        }
    }
}


