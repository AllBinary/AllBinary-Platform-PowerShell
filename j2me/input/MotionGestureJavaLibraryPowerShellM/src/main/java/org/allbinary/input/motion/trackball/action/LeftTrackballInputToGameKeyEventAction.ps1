# Generated Code Do Not Modify
# package org.allbinary.input.motion.trackball.action

class LeftTrackballInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent {
    static [object] $instance = $null

    static LeftTrackballInputToGameKeyEventAction() {
        [LeftTrackballInputToGameKeyEventAction]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_LeftTrackballInputToGameKeyEventAction() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([LeftTrackballInputToGameKeyEventAction]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [LeftTrackballInputToGameKeyEventAction]::instance = [LeftTrackballInputToGameKeyEventAction]::new().jinit_LeftTrackballInputToGameKeyEventAction_0()
        }
        return [LeftTrackballInputToGameKeyEventAction]::instance
        return $null
    }
    [object] jinit_LeftTrackballInputToGameKeyEventAction_0() {
        $this.jinit_GameKeyCompleteMotionGestureInputEvent_3('Left Action', [TrackballMotionGestureFactory]::getInstance_0().LEFT, [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        $this.initFields_LeftTrackballInputToGameKeyEventAction()
        return $this
    }
}


