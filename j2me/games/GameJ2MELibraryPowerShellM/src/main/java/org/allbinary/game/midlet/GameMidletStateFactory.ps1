# Generated Code Do Not Modify
# package org.allbinary.game.midlet

class GameMidletStateFactory : JObject {
    [object] $logUtil = $null
    [object] $currentGameState = $null
    static [object] $INSTANCE = $null

    static GameMidletStateFactory() {
        [GameMidletStateFactory]::INSTANCE = [GameMidletStateFactory]::new().jinit_GameMidletStateFactory_0()
    }

    [void] initFields_GameMidletStateFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.currentGameState = [GameStateFactory]::getInstance_0().NO_GAME_STATE
    }
    [object] jinit_GameMidletStateFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameMidletStateFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [GameMidletStateFactory]::INSTANCE
        return $null
    }
    [object] getCurrentGameState_0() {
        return $this.currentGameState
        return $null
    }
    [void] setCurrentGameState_1($currentGameState_l) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().CURRENT).append_1(' GameState: ').append_1([StringUtil]::getInstance_0().toString_1($currentGameState_l)).toString_0(), $this, 'setCurrentGameState')
        $this.currentGameState = $currentGameState_l
    }
}


