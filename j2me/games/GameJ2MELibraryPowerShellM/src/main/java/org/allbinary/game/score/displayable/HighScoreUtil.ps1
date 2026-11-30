# Generated Code Do Not Modify
# package org.allbinary.game.score.displayable

class HighScoreUtil : JObject {
    static [string] $jinterfaces = ' HighScoresResultsListener '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $highScoresFactoryInterface = $null
    [object] $highScoresArray = $null
    [object] $highScore = $null
    [object] $abeClientInformation = $null
    [object] $gameInfo = $null
    [object] $highScoresHelper = $null
    [object] $firstTime = $false
    static [object] $SUBMIT_TEXTBOX_COMMAND = $null

    static HighScoreUtil() {
        [HighScoreUtil]::SUBMIT_TEXTBOX_COMMAND = [JCommand]::new().jinit_JCommand_4('Submit', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
    }

    [void] initFields_HighScoreUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.firstTime = $true
    }
    [object] jinit_HighScoreUtil_7($highScoresFactoryInterface_l, $highScoresHelper_l, $abeClientInformation_l, $gameInfo_l, $cmdListener, $name, $highScore_l) {
        $this.jinit_JObject_0()
        $this.initFields_HighScoreUtil()
        $this.highScoresFactoryInterface = $highScoresFactoryInterface_l
        $this.highScoresHelper = $highScoresHelper_l
        $this.highScoresArray = $this.highScoresHelper.getHighScoresArray_0()
        $this.highScore = $highScore_l
        $this.abeClientInformation = $abeClientInformation_l
        $this.gameInfo = $gameInfo_l
        return $this
    }
    [void] setHighScoresArray_1($highScoresArray_l) {
        $this.highScoresArray = $highScoresArray_l
        $this.firstTime = $false
        $this.saveHighScore_0()
    }
    [void] update_1($name) {
        [HighScoreNamePersistanceSingleton]::getInstance_0().save_3($this.abeClientInformation, $this.gameInfo, $name)
        $this.highScore.setName_1($name)
    }
    [void] saveHighScore_0() {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonStrings.START).append_1([StringUtil]::getInstance_0().toString_1($this.highScore)).toString_0(), $this, 'saveHighScore')
        $size = $this.highScoresArray.Length
        if (($this.firstTime -and ($size -eq 0))) {
            $this.logUtil.putF_3('Games canvas did not give us any HighScores', $this, 'saveHighScore')
            $this.highScoresFactoryInterface.fetchHighScores_2($this.gameInfo, $this)
            return
        }
        $highScores = $null
        $highScoresAsString = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $highScores = $this.highScoresArray[$index]
            $highScores.addHighScore_1($this.highScore)
            $highScoresAsString = $highScores.toString_0()
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Added/Adding Score: ').append_1($highScoresAsString).toString_0(), $this, 'saveHighScore')
        }
        $this.highScoresHelper.setHighScoresArray_1($this.highScoresArray)
    }
    [void] submit_1($myCanvas) {
        $commandListener = $myCanvas.getCustomCommandListener_0()
        $commandListener.commandAction_2([HighScoreUtil]::SUBMIT_TEXTBOX_COMMAND, $myCanvas)
    }
}


