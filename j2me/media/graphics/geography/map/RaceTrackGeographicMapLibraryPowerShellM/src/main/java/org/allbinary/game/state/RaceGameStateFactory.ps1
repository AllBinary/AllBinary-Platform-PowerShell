# Generated Code Do Not Modify
# package org.allbinary.game.state

class RaceGameStateFactory : JObject {
    [object] $START_GAME_STATE = $null
    [object] $YELLOW_LIGHT_GAME_STATE = $null
    [object] $RED_LIGHT_GAME_STATE = $null
    static [object] $instance = $null

    static RaceGameStateFactory() {
        [RaceGameStateFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_RaceGameStateFactory() {
        $this.START_GAME_STATE = [GameStateFactory]::getInstance_0().createGameState_1('START_GAME_STATE')
        $this.YELLOW_LIGHT_GAME_STATE = [GameStateFactory]::getInstance_0().createGameState_1('YELLOW_LIGHT_GAME_STATE')
        $this.RED_LIGHT_GAME_STATE = [GameStateFactory]::getInstance_0().createGameState_1('RED_LIGHT_GAME_STATE')
    }

    [object] jinit_RaceGameStateFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_RaceGameStateFactory()
        return $this
    }
    static [object] getInstance_0() {
        if (([JR]::eq([RaceGameStateFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [RaceGameStateFactory]::instance = [RaceGameStateFactory]::new().jinit_RaceGameStateFactory_0()
        }
        return [RaceGameStateFactory]::instance
        return $null
    }
}


