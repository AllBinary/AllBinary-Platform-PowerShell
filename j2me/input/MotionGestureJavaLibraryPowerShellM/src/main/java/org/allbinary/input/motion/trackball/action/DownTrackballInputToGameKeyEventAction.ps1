# Generated Code Do Not Modify
# package org.allbinary.input.motion.trackball.action

class DownTrackballInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent {
    static [object] $instance = $null

    static DownTrackballInputToGameKeyEventAction() {
        [DownTrackballInputToGameKeyEventAction]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_DownTrackballInputToGameKeyEventAction() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([DownTrackballInputToGameKeyEventAction]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [DownTrackballInputToGameKeyEventAction]::instance = [DownTrackballInputToGameKeyEventAction]::new().jinit_DownTrackballInputToGameKeyEventAction_0()
        }
        return [DownTrackballInputToGameKeyEventAction]::instance
        return $null
    }
    [object] jinit_DownTrackballInputToGameKeyEventAction_0() {
        $this.jinit_GameKeyCompleteMotionGestureInputEvent_3('Down Action', [TrackballMotionGestureFactory]::getInstance_0().DOWN, [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        $this.initFields_DownTrackballInputToGameKeyEventAction()
        return $this
    }
}


