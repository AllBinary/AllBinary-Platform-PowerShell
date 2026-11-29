# Generated Code Do Not Modify
# package org.allbinary.game.score.displayable

class HighScoreRunnable : ARunnable {
    [object] $highScoresCanvas = $null

    [void] initFields_HighScoreRunnable() {
    }
    [object] jinit_HighScoreRunnable_1($highScoresCanvas_l) {
        $this.jinit_ARunnable_0()
        $this.initFields_HighScoreRunnable()
        $this.highScoresCanvas = $highScoresCanvas_l
        return $this
    }
    [void] run_0() {
        $commonStrings = [CommonStrings]::getInstance_0()
        $logUtil = [LogUtil]::getInstance_0()
        $highScoresCanvas_l = $this.highScoresCanvas
        try {
            $isHTML = [J2MEUtil]::isHTML_0()
            if ((-not $isHTML)) {
                while ((-not $highScoresCanvas_l.hasPainted)) {
                }
                $highScoresCanvas_l.hasPainted = $false
            }
            $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
            $systemWrapper = [ABSystemWrapper]::getInstance_0()
            $currentTimeMillis = $systemWrapper.currentTimeMillis_0()
            $logUtil.putF_3($stringMaker.append_1('HighScoresCanvas - Request repaint to be sure: ').appendlong_1($currentTimeMillis).toString_0(), $this, $commonStrings.RUN)
            $highScoresCanvas_l.repaintBehavior.onChangeRepaint_1($highScoresCanvas_l)
            if ((-not $isHTML)) {
                while ((-not $highScoresCanvas_l.hasPainted)) {
                }
            }
            $stringMaker.delete_2(0, $stringMaker.length_0())
            $logUtil.putF_3($stringMaker.append_1('HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: ').appendlong_1($currentTimeMillis).toString_0(), $this, $commonStrings.RUN)
            $highScoresCanvas_l.executeUpdate_0()
        } catch {
            $jcaughtN78817 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78817, [Exception])) {
                $e = $jcaughtN78817
            $logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
            } else {
                throw $jcaughtN78817
            }
        }
    }
}


