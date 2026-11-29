# Generated Code Do Not Modify
# package org.allbinary.game

class GameTypeFactory : JObject {
    [object] $NULL_GAME_TYPE_ARRAY = $null
    [object] $NONE = $null
    [object] $SINGLE_PLAYER = $null
    [object] $MULTI_PLAYER = $null
    [object] $BOT = $null
    static [object] $instance = $null

    static GameTypeFactory() {
        [GameTypeFactory]::instance = [GameTypeFactory]::new().jinit_GameTypeFactory_0()
    }

    [void] initFields_GameTypeFactory() {
        $this.NULL_GAME_TYPE_ARRAY = [object[]]::new(0)
        $this.NONE = [GameType]::new().jinit_GameType_1([StringUtil]::getInstance_0().NULL_STRING)
        $this.SINGLE_PLAYER = [GameType]::new().jinit_GameType_1('Single Player')
        $this.MULTI_PLAYER = [GameType]::new().jinit_GameType_1('Multi Player')
        $this.BOT = [GameType]::new().jinit_GameType_1('Artificial Player')
    }

    [object] jinit_GameTypeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameTypeFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [GameTypeFactory]::instance
        return $null
    }
}


