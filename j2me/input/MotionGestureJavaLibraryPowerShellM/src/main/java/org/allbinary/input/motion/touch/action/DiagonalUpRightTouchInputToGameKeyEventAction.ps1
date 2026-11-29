# Generated Code Do Not Modify
# package org.allbinary.input.motion.touch.action

class DiagonalUpRightTouchInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent {
    static [object] $instance = $null

    static DiagonalUpRightTouchInputToGameKeyEventAction() {
        [DiagonalUpRightTouchInputToGameKeyEventAction]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_DiagonalUpRightTouchInputToGameKeyEventAction() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([DiagonalUpRightTouchInputToGameKeyEventAction]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [DiagonalUpRightTouchInputToGameKeyEventAction]::instance = [DiagonalUpRightTouchInputToGameKeyEventAction]::new().jinit_DiagonalUpRightTouchInputToGameKeyEventAction_0()
        }
        return [DiagonalUpRightTouchInputToGameKeyEventAction]::instance
        return $null
    }
    [object] jinit_DiagonalUpRightTouchInputToGameKeyEventAction_0() {
        $this.jinit_GameKeyCompleteMotionGestureInputEvent_3('Diagonal Up Right Action', [TouchMotionGestureFactory]::getInstance_0().DIAGONAL_UP_RIGHT, [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        $this.initFields_DiagonalUpRightTouchInputToGameKeyEventAction()
        return $this
    }
}


