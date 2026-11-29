# Generated Code Do Not Modify
# package org.allbinary.game.score.remote

class RemoteHighScoresData : JObject {
    [object] $HIGH_SCORES = $null
    [object] $CUSTOMER_USER_NAME = $null
    [object] $DISPLAY_NAME = $null
    [object] $SCORE = $null
    [object] $GAME_INFO = $null
    [object] $GAME_CONFIGURATION = $null
    static [object] $SINGLETON = $null

    static RemoteHighScoresData() {
        [RemoteHighScoresData]::SINGLETON = [RemoteHighScoresData]::new().jinit_RemoteHighScoresData_0()
    }

    [void] initFields_RemoteHighScoresData() {
        $this.HIGH_SCORES = 'HIGH_SCORES'
        $this.CUSTOMER_USER_NAME = 'CUSTOMER_USER_NAME'
        $this.DISPLAY_NAME = 'DISPLAY_NAME'
        $this.SCORE = 'SCORE'
        $this.GAME_INFO = 'GAME_INFO'
        $this.GAME_CONFIGURATION = 'GAME_CONFIGURATION'
    }

    [object] jinit_RemoteHighScoresData_0() {
        $this.jinit_JObject_0()
        $this.initFields_RemoteHighScoresData()
        return $this
    }
    static [object] getInstance_0() {
        return [RemoteHighScoresData]::SINGLETON
        return $null
    }
}


