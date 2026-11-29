# Generated Code Do Not Modify
# package org.allbinary.game.score.remote

class RemoteHighScoresSubmissionProcessor : JObject {
    static [string] $jinterfaces = ' RemoteHighScoresSubmissionProcessorInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $noCrypt = $null

    [void] initFields_RemoteHighScoresSubmissionProcessor() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.noCrypt = [NoCrypt]::new().jinit_NoCrypt_0()
    }
    [object] jinit_RemoteHighScoresSubmissionProcessor_0() {
        $this.jinit_JObject_0()
        $this.initFields_RemoteHighScoresSubmissionProcessor()
        return $this
    }
    [void] process_3($remoteHighScores, $abeClientInformation, $highScore) {
        try {
            $this.logUtil.putF_3('Begin Remote HighScores Submission', $this, $this.commonStrings.PROCESS)
            $gameInfoData = [GameInfoData]::getInstance_0()
            $hashtable = $abeClientInformation.toHashtable_0()
            [HashtableUtil]::getInstance_0().putAll_2($highScore.getGameInfo_0().toHashtable_0(), $hashtable)
            $hashtable.put_2([RemoteHighScoresData]::getInstance_0().CUSTOMER_USER_NAME, 'None')
            $hashtable.put_2([RemoteHighScoresData]::getInstance_0().DISPLAY_NAME, $highScore.getName_0())
            $hashtable.put_2($gameInfoData.SOFTWARE_INFORMATION, $remoteHighScores.getSoftwareInformation_0().toString_0())
            $hashtable.put_2($remoteHighScores.ASCENDING_9, $remoteHighScores.getAscending_0().toString_0())
            $displayInfoSingleton = [DisplayInfoSingleton]::getInstance_0()
            $hashtable.put_2($displayInfoSingleton.ORIENTATION, [BooleanFactory]::getInstance_0().toStringb_1($displayInfoSingleton.isPortrait_0()))
            $hashtable.put_2([RemoteHighScoresData]::getInstance_0().GAME_CONFIGURATION, [GameConfigurationCentral]::getInstance_0().toString_0())
            $hashtable.put_2([RemoteHighScoresData]::getInstance_0().SCORE, [JLong]::toString_1($highScore.getScore_0()))
            if ([XmlRpcAbeClient]::isOnline) {
                $resultHashtable = [XmlRpcRemoteHighScoresClient]::new().jinit_XmlRpcRemoteHighScoresClient_3($abeClientInformation, 'highscoresubmissionservicessl.php', 'HighScoreSubmissionService.process').get_2($hashtable, $this.noCrypt)
                $remoteHighScores.update_1($resultHashtable)
            }
        } catch {
            $jcaughtN70996 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70996, [Exception])) {
                $e = $jcaughtN70996
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.PROCESS, $e)
            } else {
                throw $jcaughtN70996
            }
        }
    }
}


