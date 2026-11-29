# Generated Code Do Not Modify
# package org.allbinary.input.motion.trackball.action

class UpTrackballInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent {
    static [object] $instance = $null

    static UpTrackballInputToGameKeyEventAction() {
        [UpTrackballInputToGameKeyEventAction]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_UpTrackballInputToGameKeyEventAction() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([UpTrackballInputToGameKeyEventAction]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [UpTrackballInputToGameKeyEventAction]::instance = [UpTrackballInputToGameKeyEventAction]::new().jinit_UpTrackballInputToGameKeyEventAction_0()
        }
        return [UpTrackballInputToGameKeyEventAction]::instance
        return $null
    }
    [object] jinit_UpTrackballInputToGameKeyEventAction_0() {
        $this.jinit_GameKeyCompleteMotionGestureInputEvent_3('Up Action', [TrackballMotionGestureFactory]::getInstance_0().UP, [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        $this.initFields_UpTrackballInputToGameKeyEventAction()
        return $this
    }
}


