# Generated Code Do Not Modify
# package org.allbinary.game.score

class HighScoreCommandsBaseFactory : JObject {
    [object] $logUtil = $null
    [object] $HIGH_SCORE_COMMANDS = $null

    [void] initFields_HighScoreCommandsBaseFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_HighScoreCommandsBaseFactory_1($HIGH_SCORE_COMMANDS_l) {
        $this.jinit_JObject_0()
        $this.initFields_HighScoreCommandsBaseFactory()
        $this.HIGH_SCORE_COMMANDS = $HIGH_SCORE_COMMANDS_l
        return $this
    }
    [object] isHighScoreCommand_1($command) {
        $index = [JR]::i32($this.HIGH_SCORE_COMMANDS.Length - 1)
        for (; ($index -ge 0); $index--) {
            if (([JR]::eq($command, $this.HIGH_SCORE_COMMANDS[$index]))) {
                return $true
            }
        }
        return $false
        return $null
    }
    [object] getIndex_1($command) {
        $index = [JR]::i32($this.HIGH_SCORE_COMMANDS.Length - 1)
        for (; ($index -ge 0); $index--) {
            if (([JR]::eq($command, $this.HIGH_SCORE_COMMANDS[$index]))) {
                return $index
            }
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Such Command'))
        return $null
    }
}


