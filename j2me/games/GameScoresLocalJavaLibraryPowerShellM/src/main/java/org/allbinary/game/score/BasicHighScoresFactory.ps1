# Generated Code Do Not Modify
# package org.allbinary.game.score

class BasicHighScoresFactory : HighScoresBase {
    [object] $logUtil = $null
    [object] $abeClientInformation = $null
    [object] $highScoresArray = $null
    [object] $TOP = $null
    [object] $SCORES = $null
    [object] $PERSONAL_HIGH_SCORES = $null
    [object] $FETCH = $null

    [void] initFields_BasicHighScoresFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.highScoresArray = [object[]]::new(1)
        $this.TOP = 'Top'
        $this.SCORES = 'Scores'
        $this.PERSONAL_HIGH_SCORES = 'Personal Top Scores'
        $this.FETCH = 'fetchHighScores'
    }
    [object] jinit_BasicHighScoresFactory_2($abeClientInformation_l, $softwareInformation) {
        $this.jinit_HighScoresBase_0()
        $this.initFields_BasicHighScoresFactory()
        $this.abeClientInformation = $abeClientInformation_l
        return $this
    }
    [void] fetchHighScores_2($gameInfo, $highScoresResultsListener) {
        $this.logUtil.putF_3('Getting Local HighScores', $this, $this.FETCH)
        $this.fetchHighScoresPreload_3($gameInfo, $highScoresResultsListener, $true)
    }
    [void] fetchHighScoresPreload_3($gameInfo, $highScoresResultsListener, $preload) {
        try {
            $this.highScoresArray[0] = [RecordStoreHighScores]::getInstance_6($this.abeClientInformation, $gameInfo, $this.TOP, $this.PERSONAL_HIGH_SCORES, $this.SCORES, [ScoreComparator]::new().jinit_ScoreComparator_1($true))
            $highScoresResultsListener.setHighScoresArray_1($this.highScoresArray)
        } catch {
            $jcaughtN69718 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69718, [Exception])) {
                $e = $jcaughtN69718
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.FETCH, $e)
            } else {
                throw $jcaughtN69718
            }
        }
    }
    [object] createHighScoresHelper_0() {
        return [HighScoresHelper2]::new().jinit_HighScoresHelper2_0()
        return $null
    }
    static [object] loaded_1($index2) {
        if (($index2 -ge 0)) {
            return $true
        }
        return $false
        return $null
    }
}


