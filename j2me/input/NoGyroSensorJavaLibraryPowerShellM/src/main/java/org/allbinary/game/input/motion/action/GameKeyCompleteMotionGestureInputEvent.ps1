# Generated Code Do Not Modify
# package org.allbinary.game.input.motion.action

class GameKeyCompleteMotionGestureInputEvent : CompleteMotionGestureInputEvent {
    static [string] $jinterfaces = ' GameKeyEventSourceInterface '
    [object] $gameKey = $null
    [object] $gameKeyEvent = $null

    [void] initFields_GameKeyCompleteMotionGestureInputEvent() {
        $this.gameKey = [GameKey]::NULL_GAME_KEY
        $this.gameKeyEvent = [GameKeyEvent]::NONE
    }
    [object] jinit_GameKeyCompleteMotionGestureInputEvent_3($name_l, $motionGestureInput_l, $inputToGameKeyMapping) {
        $this.jinit_CompleteMotionGestureInputEvent_2($name_l, $motionGestureInput_l)
        $this.initFields_GameKeyCompleteMotionGestureInputEvent()
        return $this
    }
    [object] getSourceId_0() {
        return 0
        return $null
    }
    [void] update_0() {
    }
    [void] setGameKeyEvent_1($gameKeyEvent_l) {
        $this.gameKeyEvent = $gameKeyEvent_l
    }
    [object] getGameKeyEvent_0() {
        return $this.gameKeyEvent
        return $null
    }
    [void] setGameKey_1($gameKey_l) {
        $this.gameKey = $gameKey_l
    }
    [object] getGameKey_0() {
        return $this.gameKey
        return $null
    }
}


