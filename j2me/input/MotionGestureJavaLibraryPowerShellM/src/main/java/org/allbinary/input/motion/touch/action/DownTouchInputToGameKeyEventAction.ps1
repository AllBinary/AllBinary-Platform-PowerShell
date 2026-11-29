# Generated Code Do Not Modify
# package org.allbinary.input.motion.touch.action

class DownTouchInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent {
    static [object] $instance = $null

    static DownTouchInputToGameKeyEventAction() {
        [DownTouchInputToGameKeyEventAction]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_DownTouchInputToGameKeyEventAction() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([DownTouchInputToGameKeyEventAction]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [DownTouchInputToGameKeyEventAction]::instance = [DownTouchInputToGameKeyEventAction]::new().jinit_DownTouchInputToGameKeyEventAction_0()
        }
        return [DownTouchInputToGameKeyEventAction]::instance
        return $null
    }
    [object] jinit_DownTouchInputToGameKeyEventAction_0() {
        $this.jinit_GameKeyCompleteMotionGestureInputEvent_3('Down Action', [TouchMotionGestureFactory]::getInstance_0().DOWN, [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        $this.initFields_DownTouchInputToGameKeyEventAction()
        return $this
    }
}


