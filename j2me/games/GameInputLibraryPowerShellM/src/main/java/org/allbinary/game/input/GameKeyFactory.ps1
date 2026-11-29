# Generated Code Do Not Modify
# package org.allbinary.game.input

class GameKeyFactory : JObject {
    [object] $NONE = $null
    [object] $UP = $null
    [object] $DOWN = $null
    [object] $LEFT = $null
    [object] $RIGHT = $null
    [object] $KEY_POUND = $null
    [object] $KEY_STAR = $null
    [object] $KEY_NUM0 = $null
    [object] $KEY_NUM1 = $null
    [object] $KEY_NUM2 = $null
    [object] $KEY_NUM3 = $null
    [object] $KEY_NUM4 = $null
    [object] $KEY_NUM5 = $null
    [object] $KEY_NUM6 = $null
    [object] $KEY_NUM7 = $null
    [object] $KEY_NUM8 = $null
    [object] $KEY_NUM9 = $null
    [object] $GAME_A = $null
    [object] $GAME_B = $null
    [object] $GAME_C = $null
    [object] $GAME_D = $null
    [object] $FIRE = $null
    [object] $LEVEL_DOWN = $null
    [object] $LEVEL_UP = $null
    static [object] $instance = $null

    static GameKeyFactory() {
        [GameKeyFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_GameKeyFactory() {
        $this.NONE = [GameKey]::new().jinit_GameKey_2([JR]::i32([InputFactory]::getInstance_0().MAX - 1), 'None')
        $this.UP = [GameKey]::new().jinit_GameKey_2([Canvas]::UP, [CommonPhoneStrings]::getInstance_0().UP)
        $this.DOWN = [GameKey]::new().jinit_GameKey_2([Canvas]::DOWN, [CommonPhoneStrings]::getInstance_0().DOWN)
        $this.LEFT = [GameKey]::new().jinit_GameKey_2([Canvas]::LEFT, [CommonPhoneStrings]::getInstance_0().LEFT)
        $this.RIGHT = [GameKey]::new().jinit_GameKey_2([Canvas]::RIGHT, [CommonPhoneStrings]::getInstance_0().RIGHT)
        $this.KEY_POUND = [GameKey]::new().jinit_GameKey_2([Canvas]::KEY_POUND, 'POUND')
        $this.KEY_STAR = [GameKey]::new().jinit_GameKey_2([Canvas]::KEY_STAR, 'STAR')
        $this.KEY_NUM0 = [GameKey]::new().jinit_GameKey_2([Canvas]::KEY_NUM0, [CommonPhoneStrings]::getInstance_0().ZERO)
        $this.KEY_NUM1 = [GameKey]::new().jinit_GameKey_2([Canvas]::KEY_NUM1, [CommonPhoneStrings]::getInstance_0().ONE)
        $this.KEY_NUM2 = [GameKey]::new().jinit_GameKey_2([Canvas]::KEY_NUM2, [CommonPhoneStrings]::getInstance_0().TWO)
        $this.KEY_NUM3 = [GameKey]::new().jinit_GameKey_2([Canvas]::KEY_NUM3, [CommonPhoneStrings]::getInstance_0().THREE)
        $this.KEY_NUM4 = [GameKey]::new().jinit_GameKey_2([Canvas]::KEY_NUM4, [CommonPhoneStrings]::getInstance_0().FOUR)
        $this.KEY_NUM5 = [GameKey]::new().jinit_GameKey_2([Canvas]::KEY_NUM5, [CommonPhoneStrings]::getInstance_0().FIVE)
        $this.KEY_NUM6 = [GameKey]::new().jinit_GameKey_2([Canvas]::KEY_NUM6, [CommonPhoneStrings]::getInstance_0().SIX)
        $this.KEY_NUM7 = [GameKey]::new().jinit_GameKey_2([Canvas]::KEY_NUM7, [CommonPhoneStrings]::getInstance_0().SEVEN)
        $this.KEY_NUM8 = [GameKey]::new().jinit_GameKey_2([Canvas]::KEY_NUM8, [CommonPhoneStrings]::getInstance_0().EIGHT)
        $this.KEY_NUM9 = [GameKey]::new().jinit_GameKey_2([Canvas]::KEY_NUM9, [CommonPhoneStrings]::getInstance_0().NINE)
        $this.GAME_A = [GameKey]::new().jinit_GameKey_2([Canvas]::GAME_A, 'Game A')
        $this.GAME_B = [GameKey]::new().jinit_GameKey_2([Canvas]::GAME_B, 'Game B')
        $this.GAME_C = [GameKey]::new().jinit_GameKey_2([Canvas]::GAME_C, 'Game C')
        $this.GAME_D = [GameKey]::new().jinit_GameKey_2([Canvas]::GAME_D, 'Game D')
        $this.FIRE = [GameKey]::new().jinit_GameKey_2([Canvas]::FIRE, [CommonPhoneStrings]::getInstance_0().FIRE)
        $this.LEVEL_DOWN = [GameKey]::new().jinit_GameKey_2(([Canvas]::KEY_NUM9 + 1), 'Cheat Level Up')
        $this.LEVEL_UP = [GameKey]::new().jinit_GameKey_2(([Canvas]::KEY_NUM9 + 2), 'Cheat Level Down')
    }

    [object] jinit_GameKeyFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameKeyFactory()
        return $this
    }
    static [object] getInstance_0() {
        if (([JR]::eq([GameKeyFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [GameKeyFactory]::instance = [GameKeyFactory]::new().jinit_GameKeyFactory_0()
        }
        return [GameKeyFactory]::instance
        return $null
    }
}


