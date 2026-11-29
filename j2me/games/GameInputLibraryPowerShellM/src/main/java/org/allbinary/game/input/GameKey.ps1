# Generated Code Do Not Modify
# package org.allbinary.game.input

class GameKey : Input {
    static [object] $NULL_GAME_KEY = $null

    static GameKey() {
        [GameKey]::NULL_GAME_KEY = [GameKey]::new().jinit_GameKey_2([JR]::i32(-1), [StringUtil]::getInstance_0().NULL_STRING)
    }

    [void] initFields_GameKey() {
    }
    [object] jinit_GameKey_2($key, $name_l) {
        $this.jinit_Input_2($key, $name_l)
        $this.initFields_GameKey()
        return $this
    }
    [object] toString_0() {
        return [StringMaker]::new().jinit_StringMaker_0().append_1('GameKey ').append_1(([Input]$this).toString_0()).toString_0()
        return $null
    }
}


