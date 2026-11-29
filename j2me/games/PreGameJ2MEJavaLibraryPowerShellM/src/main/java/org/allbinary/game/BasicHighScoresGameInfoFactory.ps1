# Generated Code Do Not Modify
# package org.allbinary.game

class BasicHighScoresGameInfoFactory : JObject {
    [object] $MULTI_PLAYER_SERVER = $null
    [object] $SINGLE_PLAYER_SERVER = $null
    static [object] $SINGLETON = $null

    static BasicHighScoresGameInfoFactory() {
        [BasicHighScoresGameInfoFactory]::SINGLETON = [BasicHighScoresGameInfoFactory]::new().jinit_BasicHighScoresGameInfoFactory_0()
    }

    [void] initFields_BasicHighScoresGameInfoFactory() {
        $this.MULTI_PLAYER_SERVER = [GameInfo]::new().jinit_GameInfo_5([GameTypeFactory]::getInstance_0().MULTI_PLAYER, [GameMode]::SERVER, [PlayerTypesFactory]::getInstance_0().PLAYER_TYPE_ONE, 0, 0)
        $this.SINGLE_PLAYER_SERVER = [GameInfo]::new().jinit_GameInfo_5([GameTypeFactory]::getInstance_0().SINGLE_PLAYER, [GameMode]::SERVER, [PlayerTypesFactory]::getInstance_0().PLAYER_TYPE_ONE, 0, 0)
    }

    [object] jinit_BasicHighScoresGameInfoFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicHighScoresGameInfoFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [BasicHighScoresGameInfoFactory]::SINGLETON
        return $null
    }
}


