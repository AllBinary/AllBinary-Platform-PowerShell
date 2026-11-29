# Generated Code Do Not Modify
# package org.allbinary.game

class IntermissionFactory : JObject {
    [object] $START_LEVEL_INTERMISSION_GAME_STATE = $null
    [object] $WAIT_LEVEL_INTERMISSION_GAME_STATE = $null
    [object] $SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE = $null
    [object] $SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE = $null
    static [object] $instance = $null

    static IntermissionFactory() {
        [IntermissionFactory]::instance = [IntermissionFactory]::new().jinit_IntermissionFactory_0()
    }

    [void] initFields_IntermissionFactory() {
        $this.START_LEVEL_INTERMISSION_GAME_STATE = [GameStateFactory]::getInstance_0().createGameState_1('START_LEVEL_INTERMISSION_GAME_STATE')
        $this.WAIT_LEVEL_INTERMISSION_GAME_STATE = [GameStateFactory]::getInstance_0().createGameState_1('WAIT_LEVEL_INTERMISSION_GAME_STATE')
        $this.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE = [GameStateFactory]::getInstance_0().createGameState_1('SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE')
        $this.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE = [GameStateFactory]::getInstance_0().createGameState_1('SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE')
    }

    [object] jinit_IntermissionFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_IntermissionFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [IntermissionFactory]::instance
        return $null
    }
}


