# Generated Code Do Not Modify
# package org.allbinary.input.motion.gyro.action

class LeftOrientationInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent {
    static [object] $instance = $null

    static LeftOrientationInputToGameKeyEventAction() {
        [LeftOrientationInputToGameKeyEventAction]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_LeftOrientationInputToGameKeyEventAction() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([LeftOrientationInputToGameKeyEventAction]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [LeftOrientationInputToGameKeyEventAction]::instance = [LeftOrientationInputToGameKeyEventAction]::new().jinit_LeftOrientationInputToGameKeyEventAction_0()
        }
        return [LeftOrientationInputToGameKeyEventAction]::instance
        return $null
    }
    [object] jinit_LeftOrientationInputToGameKeyEventAction_0() {
        $this.jinit_GameKeyCompleteMotionGestureInputEvent_3('Left Action', [OrientationMotionGestureFactory]::getInstance_0().LEFT, [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        $this.initFields_LeftOrientationInputToGameKeyEventAction()
        return $this
    }
}


