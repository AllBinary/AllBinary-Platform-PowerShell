# Generated Code Do Not Modify
# package org.allbinary.game.input

class NullPlayerGameInputComposite : JObject {
    static [string] $jinterfaces = ' PlayerGameInputCompositeInterface '
    static [object] $NULL_PLAYER_GAME_INPUT_COMPOSITE = $null

    static NullPlayerGameInputComposite() {
        [NullPlayerGameInputComposite]::NULL_PLAYER_GAME_INPUT_COMPOSITE = [NullPlayerGameInputComposite]::new().jinit_NullPlayerGameInputComposite_0()
    }

    [void] initFields_NullPlayerGameInputComposite() {
    }

    [object] jinit_NullPlayerGameInputComposite_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullPlayerGameInputComposite()
        return $this
    }
    [object] getName_0() {
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
    [void] processInput_1($layerManager) {
    }
    [void] initInputProcessors_0() {
    }
    [object] getPlayerGameInput_0() {
        return [NoPlayerGameInput]::getInstance_0()
        return $null
    }
}


