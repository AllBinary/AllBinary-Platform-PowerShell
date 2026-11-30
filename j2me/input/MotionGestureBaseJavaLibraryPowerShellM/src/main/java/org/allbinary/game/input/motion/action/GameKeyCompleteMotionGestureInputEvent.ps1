# Generated Code Do Not Modify
# package org.allbinary.game.input.motion.action

class GameKeyCompleteMotionGestureInputEvent : CompleteMotionGestureInputEvent {
    static [string] $jinterfaces = ' GameKeyEventSourceInterface '
    [object] $gameKeyEventFactory = $null
    [object] $SOURCE_ID = 0
    [object] $gameKey = $null
    [object] $gameKeyEvent = $null
    [object] $inputToGameKeyMapping = $null

    [void] initFields_GameKeyCompleteMotionGestureInputEvent() {
        $this.gameKeyEventFactory = [GameKeyEventFactory]::getInstance_0()
        $this.SOURCE_ID = $this.gameKeyEventFactory.MOTION_GESTURE_SOURCE_ID
        $this.gameKey = [GameKey]::NULL_GAME_KEY
        $this.gameKeyEvent = [GameKeyEvent]::NONE
    }
    [object] jinit_GameKeyCompleteMotionGestureInputEvent_3($name_l, $motionGestureInput_l, $inputToGameKeyMapping_l) {
        $this.jinit_CompleteMotionGestureInputEvent_2($name_l, $motionGestureInput_l)
        $this.initFields_GameKeyCompleteMotionGestureInputEvent()
        $this.inputToGameKeyMapping = $inputToGameKeyMapping_l
        [GameKeyCompleteMotionGestureInputEventFactory]::getInstance_0().add_1($this)
        $this.update_0()
        return $this
    }
    [object] getSourceId_0() {
        return $this.SOURCE_ID
        return $null
    }
    [void] update_0() {
        try {
            $this.setGameKey_1($this.inputToGameKeyMapping.getInstance_1($this.getMotionGestureInput_0().getId_0()))
            $this.setGameKeyEvent_1($this.gameKeyEventFactory.getInstanceForInput_2($this, $this.getGameKey_0()))
        } catch {
            $jcaughtN67691 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67691, [Exception])) {
                $e = $jcaughtN67691
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.UPDATE, $e)
            } else {
                throw $jcaughtN67691
            }
        }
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


