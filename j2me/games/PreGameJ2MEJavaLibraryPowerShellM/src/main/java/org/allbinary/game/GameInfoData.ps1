# Generated Code Do Not Modify
# package org.allbinary.game

class GameInfoData : JObject {
    [object] $GAME_TYPE = $null
    [object] $GAME_MODE = $null
    [object] $PLAYER_TYPE = $null
    [object] $HIGHEST_LEVEL = $null
    [object] $CURRENT_LEVEL = $null
    [object] $SOFTWARE_INFORMATION = $null
    static [object] $instance = $null

    static GameInfoData() {
        [GameInfoData]::instance = [GameInfoData]::new().jinit_GameInfoData_0()
    }

    [void] initFields_GameInfoData() {
        $this.GAME_TYPE = 'GAME_TYPE'
        $this.GAME_MODE = 'GAME_MODE'
        $this.PLAYER_TYPE = 'PLAYER_TYPE'
        $this.HIGHEST_LEVEL = 'HIGHEST_LEVEL'
        $this.CURRENT_LEVEL = 'CURRENT_LEVEL'
        $this.SOFTWARE_INFORMATION = 'SOFTWARE_INFORMATION'
    }
    static [object] getInstance_0() {
        return [GameInfoData]::instance
        return $null
    }
    [object] jinit_GameInfoData_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameInfoData()
        return $this
    }
}


