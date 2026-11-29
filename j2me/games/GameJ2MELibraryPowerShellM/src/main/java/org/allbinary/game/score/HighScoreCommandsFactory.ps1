# Generated Code Do Not Modify
# package org.allbinary.game.score

class HighScoreCommandsFactory : HighScoreCommandsBaseFactory {
    static [object] $instance = $null

    static HighScoreCommandsFactory() {
        [HighScoreCommandsFactory]::instance = [HighScoreCommandsFactory]::new().jinit_HighScoreCommandsFactory_0()
    }

    [void] initFields_HighScoreCommandsFactory() {
    }
    static [object] getInstance_0() {
        return [HighScoreCommandsFactory]::instance
        return $null
    }
    [object] jinit_HighScoreCommandsFactory_0() {
        $this.jinit_HighScoreCommandsBaseFactory_1([object[]]@([HighScoreCommands]::getInstance_0().PERSONAL, [HighScoreCommands]::getInstance_0().WORLD))
        $this.initFields_HighScoreCommandsFactory()
        return $this
    }
}


