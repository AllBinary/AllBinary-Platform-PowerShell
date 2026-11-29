# Generated Code Do Not Modify
# package org.allbinary.input.motion.gyro.action

class DownOrientationInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent {
    static [object] $instance = $null

    static DownOrientationInputToGameKeyEventAction() {
        [DownOrientationInputToGameKeyEventAction]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_DownOrientationInputToGameKeyEventAction() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([DownOrientationInputToGameKeyEventAction]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [DownOrientationInputToGameKeyEventAction]::instance = [DownOrientationInputToGameKeyEventAction]::new().jinit_DownOrientationInputToGameKeyEventAction_0()
        }
        return [DownOrientationInputToGameKeyEventAction]::instance
        return $null
    }
    [object] jinit_DownOrientationInputToGameKeyEventAction_0() {
        $this.jinit_GameKeyCompleteMotionGestureInputEvent_3('Down Action', [OrientationMotionGestureFactory]::getInstance_0().DOWN, [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        $this.initFields_DownOrientationInputToGameKeyEventAction()
        return $this
    }
}


