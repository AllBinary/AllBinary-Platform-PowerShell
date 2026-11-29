# Generated Code Do Not Modify
# package org.allbinary.game.score

class HighScoresHelperBase : JObject {
    static [string] $jinterfaces = ' HighScoresHelperBaseInterface '
    [object] $logUtil = $null
    [object] $highScoresArrayP = $null

    [void] initFields_HighScoresHelperBase() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.highScoresArrayP = [LastFetchHighScoresFactory]::getInstance_0().highScoresArray
    }

    [object] jinit_HighScoresHelperBase_0() {
        $this.jinit_JObject_0()
        $this.initFields_HighScoresHelperBase()
        return $this
    }
    [void] setHighScoresArray_1($highScoresArrayP_l) {
        if ((-not [JR]::isNull($highScoresArrayP_l))) {
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($commonStrings.START).appendint_1($highScoresArrayP_l.Length).toString_0(), $this, 'setHighScoresArray')
        } else {
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.putF_3($commonStrings.START, $this, 'setHighScoresArray')
        }
        $this.highScoresArrayP = $highScoresArrayP_l
    }
    [object] getNextHighScores_0() {
        return [NullHighScoresSingletonFactory]::getInstance_0()
        return $null
    }
    [object] isAnyHighScores_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] setSelectedHighScores_1($selectedHighScores) {
    }
    [object] getSelectedHighScores_0() {
        return [NullHighScoresSingletonFactory]::getInstance_0()
        return $null
    }
    [object] getHighScoresArray_0() {
        return $this.highScoresArrayP
        return $null
    }
    [void] selectHighScores_0() {
    }
}


