# Generated Code Do Not Modify
# package org.allbinary.game

class PlayerTypesFactory : JObject {
    [object] $PLAYER_TYPE_ONE = $null
    [object] $PLAYER_TYPE_TWO = $null
    [object] $PLAYER_TYPE_THREE = $null
    static [object] $SINGLETON = $null

    static PlayerTypesFactory() {
        [PlayerTypesFactory]::SINGLETON = [PlayerTypesFactory]::new().jinit_PlayerTypesFactory_0()
    }

    [void] initFields_PlayerTypesFactory() {
        $this.PLAYER_TYPE_ONE = [PlayerType]::new().jinit_PlayerType_2('Player Type One', 0)
        $this.PLAYER_TYPE_TWO = [PlayerType]::new().jinit_PlayerType_2('Player Type Two', 1)
        $this.PLAYER_TYPE_THREE = [PlayerType]::new().jinit_PlayerType_2('Player Type Three', 2)
    }

    [object] jinit_PlayerTypesFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PlayerTypesFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [PlayerTypesFactory]::SINGLETON
        return $null
    }
}


