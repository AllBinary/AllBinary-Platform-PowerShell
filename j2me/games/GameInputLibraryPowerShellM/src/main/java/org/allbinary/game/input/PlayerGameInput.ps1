# Generated Code Do Not Modify
# package org.allbinary.game.input

class PlayerGameInput : GameInput {
    static [string] $jinterfaces = ' GameKeyEventListenerInterface '
    [object] $gameInputStrings = $null
    [object] $playerInputId = 0

    [void] initFields_PlayerGameInput() {
        $this.gameInputStrings = [GameInputStrings]::getInstance_0()
    }
    [object] jinit_PlayerGameInput_3($gameKeyEventList_l, $removalGameKeyEventList_l, $playerInputId_l) {
        $this.jinit_GameInput_2($gameKeyEventList_l, $removalGameKeyEventList_l)
        $this.initFields_PlayerGameInput()
        $this.playerInputId = $playerInputId_l
        return $this
    }
    [void] onPressGameKeyEvent_1($gameKeyEvent) {
        $this.add_1($gameKeyEvent)
        $this.addForRemoval_1($gameKeyEvent)
    }
    [void] onDownGameKeyEvent_1($gameKeyEvent) {
        $this.add_1($gameKeyEvent)
    }
    [void] onDownKeyEvent_1($gameKeyEvent) {
        $this.add_1($gameKeyEvent)
        $this.addForRemoval_1($gameKeyEvent)
    }
    [void] onDownKey_1($gameKeyEvent) {
        [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().START_LABEL).append_1($gameKeyEvent.toString_0()).toString_0(), $this, $this.gameInputStrings.ON_DOWN_GAME_KEY)
    }
    [void] onUpGameKeyEvent_1($gameKeyEvent) {
        $this.addForRemoval_1($gameKeyEvent)
    }
    [void] onUpKeyEvent_1($gameKeyEvent) {
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [object] getPlayerInputId_0() {
        return $this.playerInputId
        return $null
    }
}


