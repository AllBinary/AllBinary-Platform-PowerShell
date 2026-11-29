# Generated Code Do Not Modify
# package org.allbinary.input.motion.touch.action

class UpTouchInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent {
    static [object] $instance = $null

    static UpTouchInputToGameKeyEventAction() {
        [UpTouchInputToGameKeyEventAction]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_UpTouchInputToGameKeyEventAction() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([UpTouchInputToGameKeyEventAction]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [UpTouchInputToGameKeyEventAction]::instance = [UpTouchInputToGameKeyEventAction]::new().jinit_UpTouchInputToGameKeyEventAction_0()
        }
        return [UpTouchInputToGameKeyEventAction]::instance
        return $null
    }
    [object] jinit_UpTouchInputToGameKeyEventAction_0() {
        $this.jinit_GameKeyCompleteMotionGestureInputEvent_3('Up Action', [TouchMotionGestureFactory]::getInstance_0().UP, [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        $this.initFields_UpTouchInputToGameKeyEventAction()
        return $this
    }
}


