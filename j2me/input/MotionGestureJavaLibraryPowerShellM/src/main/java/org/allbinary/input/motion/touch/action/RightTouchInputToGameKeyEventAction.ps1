# Generated Code Do Not Modify
# package org.allbinary.input.motion.touch.action

class RightTouchInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent {
    static [object] $instance = $null

    static RightTouchInputToGameKeyEventAction() {
        [RightTouchInputToGameKeyEventAction]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_RightTouchInputToGameKeyEventAction() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([RightTouchInputToGameKeyEventAction]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [RightTouchInputToGameKeyEventAction]::instance = [RightTouchInputToGameKeyEventAction]::new().jinit_RightTouchInputToGameKeyEventAction_0()
        }
        return [RightTouchInputToGameKeyEventAction]::instance
        return $null
    }
    [object] jinit_RightTouchInputToGameKeyEventAction_0() {
        $this.jinit_GameKeyCompleteMotionGestureInputEvent_3('Right Action', [TouchMotionGestureFactory]::getInstance_0().RIGHT, [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        $this.initFields_RightTouchInputToGameKeyEventAction()
        return $this
    }
}


