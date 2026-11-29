# Generated Code Do Not Modify
# package org.allbinary.game.state

class GameStateFactory : JObject {
    [object] $index = 0
    [object] $NO_GAME_STATE = $null
    [object] $PLAYING_GAME_STATE = $null
    [object] $SHOW_END_RESULT_GAME_STATE = $null
    [object] $SHOW_HIGH_SCORE_GAME_STATE = $null
    static [object] $instance = $null

    static GameStateFactory() {
        [GameStateFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_GameStateFactory() {
        $this.index = 0
        $this.NO_GAME_STATE = $this.createGameState_1('NO_GAME_STATE')
        $this.PLAYING_GAME_STATE = $this.createGameState_1('PLAYING_GAME_STATE')
        $this.SHOW_END_RESULT_GAME_STATE = $this.createGameState_1('SHOW_END_RESULT_GAME_STATE')
        $this.SHOW_HIGH_SCORE_GAME_STATE = $this.createGameState_1('SHOW_HIGH_SCORE_GAME_STATE')
    }
    static [object] getInstance_0() {
        if (([JR]::eq([GameStateFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [GameStateFactory]::instance = [GameStateFactory]::new().jinit_GameStateFactory_0()
        }
        return [GameStateFactory]::instance
        return $null
    }
    [object] jinit_GameStateFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameStateFactory()
        return $this
    }
    [object] createGameState_1($name) {
        return [GameState]::new().jinit_GameState_2($name, ($this.index++))
        return $null
    }
}


