# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance

class GameDifficultyFactory : JObject {
    [object] $level = 0
    static [object] $instance = $null

    static GameDifficultyFactory() {
        [GameDifficultyFactory]::instance = [GameDifficultyFactory]::new().jinit_GameDifficultyFactory_0()
    }

    [void] initFields_GameDifficultyFactory() {
        $this.level = 0
    }

    [object] jinit_GameDifficultyFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameDifficultyFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [GameDifficultyFactory]::instance
        return $null
    }
    [void] setLevel_1($level_l) {
        $this.level = $level_l
    }
    [object] getLevel_0() {
        return $this.level
        return $null
    }
}


