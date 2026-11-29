# Generated Code Do Not Modify
# package org.allbinary.input.motion.touch.action

class LeftTouchInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent {
    static [object] $instance = $null

    static LeftTouchInputToGameKeyEventAction() {
        [LeftTouchInputToGameKeyEventAction]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_LeftTouchInputToGameKeyEventAction() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([LeftTouchInputToGameKeyEventAction]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [LeftTouchInputToGameKeyEventAction]::instance = [LeftTouchInputToGameKeyEventAction]::new().jinit_LeftTouchInputToGameKeyEventAction_0()
        }
        return [LeftTouchInputToGameKeyEventAction]::instance
        return $null
    }
    [object] jinit_LeftTouchInputToGameKeyEventAction_0() {
        $this.jinit_GameKeyCompleteMotionGestureInputEvent_3('Left Action', [TouchMotionGestureFactory]::getInstance_0().LEFT, [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        $this.initFields_LeftTouchInputToGameKeyEventAction()
        return $this
    }
}


