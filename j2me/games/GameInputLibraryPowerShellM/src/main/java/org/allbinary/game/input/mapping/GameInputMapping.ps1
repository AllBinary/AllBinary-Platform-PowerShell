# Generated Code Do Not Modify
# package org.allbinary.game.input.mapping

class GameInputMapping : JObject {
    [object] $name = $null
    [object] $gameKey = $null

    [void] initFields_GameInputMapping() {
        $this.name = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.gameKey = [GameKey]::NULL_GAME_KEY
    }
    [object] jinit_GameInputMapping_2($name_l, $gameKey_l) {
        $this.jinit_JObject_0()
        $this.initFields_GameInputMapping()
        $this.setName_1($name_l)
        $this.setGameKey_1($gameKey_l)
        return $this
    }
    [void] setGameKey_1($gameKey_l) {
        $this.gameKey = $gameKey_l
    }
    [object] getGameKey_0() {
        return $this.gameKey
        return $null
    }
    [void] setName_1($name_l) {
        $this.name = $name_l
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
}


