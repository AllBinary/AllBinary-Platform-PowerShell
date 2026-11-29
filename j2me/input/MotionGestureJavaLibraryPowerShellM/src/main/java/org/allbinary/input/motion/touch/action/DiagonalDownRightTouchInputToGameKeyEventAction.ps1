# Generated Code Do Not Modify
# package org.allbinary.input.motion.touch.action

class DiagonalDownRightTouchInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent {
    static [object] $instance = $null

    static DiagonalDownRightTouchInputToGameKeyEventAction() {
        [DiagonalDownRightTouchInputToGameKeyEventAction]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_DiagonalDownRightTouchInputToGameKeyEventAction() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([DiagonalDownRightTouchInputToGameKeyEventAction]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [DiagonalDownRightTouchInputToGameKeyEventAction]::instance = [DiagonalDownRightTouchInputToGameKeyEventAction]::new().jinit_DiagonalDownRightTouchInputToGameKeyEventAction_0()
        }
        return [DiagonalDownRightTouchInputToGameKeyEventAction]::instance
        return $null
    }
    [object] jinit_DiagonalDownRightTouchInputToGameKeyEventAction_0() {
        $this.jinit_GameKeyCompleteMotionGestureInputEvent_3('Diagonal Down Right Action', [TouchMotionGestureFactory]::getInstance_0().DIAGONAL_DOWN_RIGHT, [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        $this.initFields_DiagonalDownRightTouchInputToGameKeyEventAction()
        return $this
    }
}


