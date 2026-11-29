# Generated Code Do Not Modify
# package org.allbinary.input.motion.gyro.action

class RightOrientationInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent {
    static [object] $instance = $null

    static RightOrientationInputToGameKeyEventAction() {
        [RightOrientationInputToGameKeyEventAction]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_RightOrientationInputToGameKeyEventAction() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([RightOrientationInputToGameKeyEventAction]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [RightOrientationInputToGameKeyEventAction]::instance = [RightOrientationInputToGameKeyEventAction]::new().jinit_RightOrientationInputToGameKeyEventAction_0()
        }
        return [RightOrientationInputToGameKeyEventAction]::instance
        return $null
    }
    [object] jinit_RightOrientationInputToGameKeyEventAction_0() {
        $this.jinit_GameKeyCompleteMotionGestureInputEvent_3('Right Action', [OrientationMotionGestureFactory]::getInstance_0().RIGHT, [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        $this.initFields_RightOrientationInputToGameKeyEventAction()
        return $this
    }
}


