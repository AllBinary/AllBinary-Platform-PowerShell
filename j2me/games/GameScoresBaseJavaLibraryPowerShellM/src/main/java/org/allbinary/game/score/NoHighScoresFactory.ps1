# Generated Code Do Not Modify
# package org.allbinary.game.score

class NoHighScoresFactory : HighScoresBase {
    [object] $logUtil = $null
    [object] $NO_HIGH_SCORES = $null
    static [object] $instance = $null

    static NoHighScoresFactory() {
        [NoHighScoresFactory]::instance = [NoHighScoresFactory]::new().jinit_NoHighScoresFactory_0()
    }

    [void] initFields_NoHighScoresFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.NO_HIGH_SCORES = [object[]]::new(0)
    }
    static [object] getInstance_0() {
        return [NoHighScoresFactory]::instance
        return $null
    }
    [object] jinit_NoHighScoresFactory_0() {
        $this.jinit_HighScoresBase_0()
        $this.initFields_NoHighScoresFactory()
        return $this
    }
    [void] fetchHighScores_2($gameInfo, $highScoresResultsListener) {
        $this.logUtil.putF_3('Getting No HighScores', $this, 'fetchHighScores')
        $highScoresResultsListener.setHighScoresArray_1($this.NO_HIGH_SCORES)
    }
    [object] createHighScoresHelper_0() {
        return [HighScoresHelperBase]::new().jinit_HighScoresHelperBase_0()
        return $null
    }
}


