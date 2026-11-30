# Generated Code Do Not Modify
# package org.allbinary.game.score

class HighScoreCommands : JObject {
    [object] $DISPLAY = $null
    [object] $PERSONAL = $null
    [object] $WORLD = $null
    static [object] $instance = $null

    static HighScoreCommands() {
        [HighScoreCommands]::instance = [HighScoreCommands]::new().jinit_HighScoreCommands_0()
    }

    [void] initFields_HighScoreCommands() {
        $this.DISPLAY = [JCommand]::new().jinit_JCommand_4('Scores', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        $this.PERSONAL = [JCommand]::new().jinit_JCommand_4('Personal', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        $this.WORLD = [JCommand]::new().jinit_JCommand_4('World', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
    }

    [object] jinit_HighScoreCommands_0() {
        $this.jinit_JObject_0()
        $this.initFields_HighScoreCommands()
        return $this
    }
    static [object] getInstance_0() {
        return [HighScoreCommands]::instance
        return $null
    }
}


