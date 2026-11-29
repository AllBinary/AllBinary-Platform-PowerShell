# Generated Code Do Not Modify
# package org.allbinary.input.motion.touch.action

class DiagonalDownLeftTouchInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent {
    static [object] $instance = $null

    static DiagonalDownLeftTouchInputToGameKeyEventAction() {
        [DiagonalDownLeftTouchInputToGameKeyEventAction]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_DiagonalDownLeftTouchInputToGameKeyEventAction() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([DiagonalDownLeftTouchInputToGameKeyEventAction]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [DiagonalDownLeftTouchInputToGameKeyEventAction]::instance = [DiagonalDownLeftTouchInputToGameKeyEventAction]::new().jinit_DiagonalDownLeftTouchInputToGameKeyEventAction_0()
        }
        return [DiagonalDownLeftTouchInputToGameKeyEventAction]::instance
        return $null
    }
    [object] jinit_DiagonalDownLeftTouchInputToGameKeyEventAction_0() {
        $this.jinit_GameKeyCompleteMotionGestureInputEvent_3('Diagonal Down Left Action', [TouchMotionGestureFactory]::getInstance_0().DIAGONAL_DOWN_LEFT, [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        $this.initFields_DiagonalDownLeftTouchInputToGameKeyEventAction()
        return $this
    }
}


