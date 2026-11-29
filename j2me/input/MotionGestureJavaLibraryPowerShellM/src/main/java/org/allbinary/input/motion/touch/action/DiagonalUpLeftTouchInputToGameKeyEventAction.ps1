# Generated Code Do Not Modify
# package org.allbinary.input.motion.touch.action

class DiagonalUpLeftTouchInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent {
    static [object] $instance = $null

    static DiagonalUpLeftTouchInputToGameKeyEventAction() {
        [DiagonalUpLeftTouchInputToGameKeyEventAction]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_DiagonalUpLeftTouchInputToGameKeyEventAction() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([DiagonalUpLeftTouchInputToGameKeyEventAction]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [DiagonalUpLeftTouchInputToGameKeyEventAction]::instance = [DiagonalUpLeftTouchInputToGameKeyEventAction]::new().jinit_DiagonalUpLeftTouchInputToGameKeyEventAction_0()
        }
        return [DiagonalUpLeftTouchInputToGameKeyEventAction]::instance
        return $null
    }
    [object] jinit_DiagonalUpLeftTouchInputToGameKeyEventAction_0() {
        $this.jinit_GameKeyCompleteMotionGestureInputEvent_3('Diagonal Up Left Action', [TouchMotionGestureFactory]::getInstance_0().DIAGONAL_UP_LEFT, [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        $this.initFields_DiagonalUpLeftTouchInputToGameKeyEventAction()
        return $this
    }
}


