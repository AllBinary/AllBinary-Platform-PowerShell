# Generated Code Do Not Modify
# package org.allbinary.game.score

class BasicHighScoresFactory : HighScoresBase {
    [object] $logUtil = $null
    [object] $abeClientInformation = $null
    [object] $softwareInformation = $null
    [object] $highScoresArray = $null
    [object] $TOP = $null
    [object] $SCORES = $null
    [object] $PERSONAL_HIGH_SCORES = $null
    [object] $WORLD_TOP_SCORES = $null
    [object] $FETCH = $null

    [void] initFields_BasicHighScoresFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.highScoresArray = [object[]]::new(2)
        $this.TOP = 'Top'
        $this.SCORES = 'Scores'
        $this.PERSONAL_HIGH_SCORES = 'Personal Top Scores'
        $this.WORLD_TOP_SCORES = 'World Top Scores'
        $this.FETCH = 'fetchHighScores'
    }
    [object] jinit_BasicHighScoresFactory_2($abeClientInformation_l, $softwareInformation_l) {
        $this.jinit_HighScoresBase_0()
        $this.initFields_BasicHighScoresFactory()
        $this.abeClientInformation = $abeClientInformation_l
        $this.softwareInformation = $softwareInformation_l
        return $this
    }
    [void] fetchHighScores_2($gameInfo, $highScoresResultsListener) {
        $this.logUtil.putF_3('Getting Remote/Local HighScores', $this, $this.FETCH)
        $this.fetchHighScoresPreload_3($gameInfo, $highScoresResultsListener, $true)
    }
    [void] fetchHighScoresPreload_3($gameInfo, $highScoresResultsListener, $preload) {
        [SecondaryThreadPool]::getInstance_0().runTask_1([BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1]::new().jinit_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1_4($gameInfo, $preload, $highScoresResultsListener, $this))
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

class BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1 : ARunnable {
    [object] $gameInfo = $null
    [object] $preload = $false
    [object] $highScoresResultsListener = $null
    [object] $jouter = $null

    [void] initFields_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1() {
    }
        [object] jinit_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1_4($gameInfo_l, $preload_l, $highScoresResultsListener_l, $jouter_l) {
            $this.jinit_ARunnable_0()
            $this.initFields_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1()
            $this.gameInfo = $gameInfo_l
            $this.preload = $preload_l
            $this.highScoresResultsListener = $highScoresResultsListener_l
            $this.jouter = $jouter_l
            return $this
        }
        [void] run_0() {
            $logUtil = [LogUtil]::getInstance_0()
            try {
                $logUtil.putF_3($this.jouter.commonStrings.START, $this, $this.jouter.FETCH)
                $this.jouter.highScoresArray[0] = [RecordStoreHighScores]::getInstance_6($this.jouter.abeClientInformation, $this.gameInfo, $this.jouter.TOP, $this.jouter.PERSONAL_HIGH_SCORES, $this.jouter.SCORES, [ScoreComparator]::new().jinit_ScoreComparator_1($true))
                $gameType = $this.gameInfo.getGameType_0()
                $gameTypeFactory = [GameTypeFactory]::getInstance_0()
                $gameInfo2 = $this.gameInfo
                if ((([JR]::eq($gameType, $gameTypeFactory.SINGLE_PLAYER)) -or ([JR]::eq($gameType, $gameTypeFactory.BOT)))) {
                    $gameInfo2 = [BasicHighScoresGameInfoFactory]::getInstance_0().SINGLE_PLAYER_SERVER
                } elseif (([JR]::eq($gameType, $gameTypeFactory.MULTI_PLAYER))) {
                    $gameInfo2 = [BasicHighScoresGameInfoFactory]::getInstance_0().MULTI_PLAYER_SERVER
                }
                $this.jouter.highScoresArray[1] = [RemoteHighScores]::getInstancePreload_7($this.jouter.abeClientInformation, $this.jouter.softwareInformation, $gameInfo2, $this.jouter.WORLD_TOP_SCORES, $this.jouter.SCORES, [BooleanFactory]::getInstance_0().FALSE, $this.preload)
                $logUtil.putF_3($this.jouter.commonStrings.END, $this, $this.jouter.FETCH)
                [LastFetchHighScoresFactory]::getInstance_0().highScoresArray = $this.jouter.highScoresArray
                $this.highScoresResultsListener.setHighScoresArray_1($this.jouter.highScoresArray)
            } catch {
                $jcaughtN71410 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN71410, [Exception])) {
                    $e = $jcaughtN71410
                $logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.jouter.FETCH, $e)
                } else {
                    throw $jcaughtN71410
                }
            }
        }
}


