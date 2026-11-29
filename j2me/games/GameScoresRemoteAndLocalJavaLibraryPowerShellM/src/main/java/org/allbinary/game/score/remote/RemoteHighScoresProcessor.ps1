# Generated Code Do Not Modify
# package org.allbinary.game.score.remote

class RemoteHighScoresProcessor : JObject {
    static [string] $jinterfaces = ' RemoteHighScoresProcessorInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $noCrypt = $null

    [void] initFields_RemoteHighScoresProcessor() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.noCrypt = [NoCrypt]::new().jinit_NoCrypt_0()
    }
    [object] jinit_RemoteHighScoresProcessor_0() {
        $this.jinit_JObject_0()
        $this.initFields_RemoteHighScoresProcessor()
        return $this
    }
    [void] process_3($remoteHighScores, $abeClientInformation, $gameInfo) {
        $this.logUtil.putF_3('Begin Remote HighScores Retrieval', $this, $this.commonStrings.PROCESS)
        $gameInfoData = [GameInfoData]::getInstance_0()
        $hashtable = $abeClientInformation.toHashtable_0()
        [HashtableUtil]::getInstance_0().putAll_2($gameInfo.toHashtable_0(), $hashtable)
        $hashtable.put_2($gameInfoData.SOFTWARE_INFORMATION, $remoteHighScores.getSoftwareInformation_0().toString_0())
        $hashtable.put_2($remoteHighScores.ASCENDING_9, $remoteHighScores.getAscending_0().toString_0())
        $displayInfoSingleton = [DisplayInfoSingleton]::getInstance_0()
        $hashtable.put_2($displayInfoSingleton.ORIENTATION, [BooleanFactory]::getInstance_0().toStringb_1($displayInfoSingleton.isPortrait_0()))
        $hashtable.put_2([RemoteHighScoresData]::getInstance_0().GAME_CONFIGURATION, [GameConfigurationCentral]::getInstance_0().toString_0())
        if ([XmlRpcAbeClient]::isOnline) {
            $resultHashtable = [XmlRpcRemoteHighScoresClient]::new().jinit_XmlRpcRemoteHighScoresClient_3($abeClientInformation, 'highscoresservicessl.php', 'HighScoresService.process').get_2($hashtable, $this.noCrypt)
            $remoteHighScores.update_1($resultHashtable)
        }
    }
}


