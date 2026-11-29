# Generated Code Do Not Modify
# package org.allbinary.input.motion.gyro.action

class RollRightOrientationInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent {
    static [object] $instance = $null

    static RollRightOrientationInputToGameKeyEventAction() {
        [RollRightOrientationInputToGameKeyEventAction]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_RollRightOrientationInputToGameKeyEventAction() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([RollRightOrientationInputToGameKeyEventAction]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [RollRightOrientationInputToGameKeyEventAction]::instance = [RollRightOrientationInputToGameKeyEventAction]::new().jinit_RollRightOrientationInputToGameKeyEventAction_0()
        }
        return [RollRightOrientationInputToGameKeyEventAction]::instance
        return $null
    }
    [object] jinit_RollRightOrientationInputToGameKeyEventAction_0() {
        $this.jinit_GameKeyCompleteMotionGestureInputEvent_3('Roll Right Action', [OrientationMotionGestureFactory]::getInstance_0().ROLL_RIGHT, [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        $this.initFields_RollRightOrientationInputToGameKeyEventAction()
        return $this
    }
}


