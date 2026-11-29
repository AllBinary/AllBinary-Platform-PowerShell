# Generated Code Do Not Modify
# package org.allbinary.input.motion.gyro.action

class UpOrientationInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent {
    static [object] $instance = $null

    static UpOrientationInputToGameKeyEventAction() {
        [UpOrientationInputToGameKeyEventAction]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_UpOrientationInputToGameKeyEventAction() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([UpOrientationInputToGameKeyEventAction]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [UpOrientationInputToGameKeyEventAction]::instance = [UpOrientationInputToGameKeyEventAction]::new().jinit_UpOrientationInputToGameKeyEventAction_0()
        }
        return [UpOrientationInputToGameKeyEventAction]::instance
        return $null
    }
    [object] jinit_UpOrientationInputToGameKeyEventAction_0() {
        $this.jinit_GameKeyCompleteMotionGestureInputEvent_3('Up Action', [OrientationMotionGestureFactory]::getInstance_0().UP, [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        $this.initFields_UpOrientationInputToGameKeyEventAction()
        return $this
    }
}


