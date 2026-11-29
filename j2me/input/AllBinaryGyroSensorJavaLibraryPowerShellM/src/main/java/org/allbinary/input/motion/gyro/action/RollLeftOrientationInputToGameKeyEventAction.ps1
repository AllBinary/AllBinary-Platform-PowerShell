# Generated Code Do Not Modify
# package org.allbinary.input.motion.gyro.action

class RollLeftOrientationInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent {
    static [object] $instance = $null

    static RollLeftOrientationInputToGameKeyEventAction() {
        [RollLeftOrientationInputToGameKeyEventAction]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_RollLeftOrientationInputToGameKeyEventAction() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([RollLeftOrientationInputToGameKeyEventAction]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [RollLeftOrientationInputToGameKeyEventAction]::instance = [RollLeftOrientationInputToGameKeyEventAction]::new().jinit_RollLeftOrientationInputToGameKeyEventAction_0()
        }
        return [RollLeftOrientationInputToGameKeyEventAction]::instance
        return $null
    }
    [object] jinit_RollLeftOrientationInputToGameKeyEventAction_0() {
        $this.jinit_GameKeyCompleteMotionGestureInputEvent_3('Roll Left Action', [OrientationMotionGestureFactory]::getInstance_0().ROLL_LEFT, [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        $this.initFields_RollLeftOrientationInputToGameKeyEventAction()
        return $this
    }
}


