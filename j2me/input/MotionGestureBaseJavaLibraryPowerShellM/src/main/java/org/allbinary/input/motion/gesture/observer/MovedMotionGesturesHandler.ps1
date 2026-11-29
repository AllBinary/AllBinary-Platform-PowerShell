# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer

class MovedMotionGesturesHandler : BasicEventHandler {
    static [object] $SINGLETON = $null

    static MovedMotionGesturesHandler() {
        [MovedMotionGesturesHandler]::SINGLETON = [MovedMotionGesturesHandler]::new().jinit_MovedMotionGesturesHandler_0()
    }

    [void] initFields_MovedMotionGesturesHandler() {
    }
    static [object] getInstance_0() {
        return [MovedMotionGesturesHandler]::SINGLETON
        return $null
    }
    [object] jinit_MovedMotionGesturesHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_MovedMotionGesturesHandler()
        return $this
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $baseMotionGestureEventListener = $eventListenerInterface
        $baseMotionGestureEventListener.onMotionGestureEvent_1($eventObject)
    }
}


