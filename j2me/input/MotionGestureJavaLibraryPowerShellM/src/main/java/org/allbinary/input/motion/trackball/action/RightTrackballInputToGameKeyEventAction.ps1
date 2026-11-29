# Generated Code Do Not Modify
# package org.allbinary.input.motion.trackball.action

class RightTrackballInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent {
    static [object] $instance = $null

    static RightTrackballInputToGameKeyEventAction() {
        [RightTrackballInputToGameKeyEventAction]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_RightTrackballInputToGameKeyEventAction() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([RightTrackballInputToGameKeyEventAction]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [RightTrackballInputToGameKeyEventAction]::instance = [RightTrackballInputToGameKeyEventAction]::new().jinit_RightTrackballInputToGameKeyEventAction_0()
        }
        return [RightTrackballInputToGameKeyEventAction]::instance
        return $null
    }
    [object] jinit_RightTrackballInputToGameKeyEventAction_0() {
        $this.jinit_GameKeyCompleteMotionGestureInputEvent_3('Right Action', [TrackballMotionGestureFactory]::getInstance_0().RIGHT, [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        $this.initFields_RightTrackballInputToGameKeyEventAction()
        return $this
    }
}


