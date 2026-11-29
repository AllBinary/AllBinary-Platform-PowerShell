# Generated Code Do Not Modify
# package org.allbinary.game.input

class GameKeyMappingFactory : JObject {
    [object] $intKeyToGameKey = $null
    static [object] $instance = $null

    static GameKeyMappingFactory() {
        [GameKeyMappingFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_GameKeyMappingFactory() {
        $this.intKeyToGameKey = [object[]]::new([InputFactory]::getInstance_0().MAX)
    }
    static [object] getInstance_0() {
        if (([JR]::eq([GameKeyMappingFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [GameKeyMappingFactory]::instance = [GameKeyMappingFactory]::new().jinit_GameKeyMappingFactory_0()
        }
        return [GameKeyMappingFactory]::instance
        return $null
    }
    [object] jinit_GameKeyMappingFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameKeyMappingFactory()
        $gameKeyFactory = [GameKeyFactory]::getInstance_0()
        $this.setGameKey_1($gameKeyFactory.NONE)
        $this.setGameKey_1($gameKeyFactory.UP)
        $this.setGameKey_1($gameKeyFactory.DOWN)
        $this.setGameKey_1($gameKeyFactory.LEFT)
        $this.setGameKey_1($gameKeyFactory.RIGHT)
        $this.setGameKey_1($gameKeyFactory.KEY_POUND)
        $this.setGameKey_1($gameKeyFactory.KEY_STAR)
        $this.setGameKey_1($gameKeyFactory.KEY_NUM0)
        $this.setGameKey_1($gameKeyFactory.KEY_NUM1)
        $this.setGameKey_1($gameKeyFactory.KEY_NUM2)
        $this.setGameKey_1($gameKeyFactory.KEY_NUM3)
        $this.setGameKey_1($gameKeyFactory.KEY_NUM4)
        $this.setGameKey_1($gameKeyFactory.KEY_NUM5)
        $this.setGameKey_1($gameKeyFactory.KEY_NUM6)
        $this.setGameKey_1($gameKeyFactory.KEY_NUM7)
        $this.setGameKey_1($gameKeyFactory.KEY_NUM8)
        $this.setGameKey_1($gameKeyFactory.KEY_NUM9)
        $this.setGameKey_1($gameKeyFactory.GAME_A)
        $this.setGameKey_1($gameKeyFactory.GAME_B)
        $this.setGameKey_1($gameKeyFactory.GAME_C)
        $this.setGameKey_1($gameKeyFactory.GAME_D)
        $this.setGameKey_1($gameKeyFactory.FIRE)
        $this.setGameKey_1($gameKeyFactory.LEVEL_DOWN)
        $this.setGameKey_1($gameKeyFactory.LEVEL_UP)
        return $this
    }
    [object] getGameKey_1($key) {
        return $this.intKeyToGameKey[$key]
        return $null
    }
    [void] setGameKey_1($gameKey) {
        $this.intKeyToGameKey[$gameKey.getId_0()] = $gameKey
    }
}


