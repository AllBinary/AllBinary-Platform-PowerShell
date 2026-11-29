# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer

class BasicMotionGesturesHandler : BasicEventHandler {
    static [object] $SINGLETON = $null

    static BasicMotionGesturesHandler() {
        [BasicMotionGesturesHandler]::SINGLETON = [BasicMotionGesturesHandler]::new().jinit_BasicMotionGesturesHandler_0()
    }

    [void] initFields_BasicMotionGesturesHandler() {
    }
    static [object] getInstance_0() {
        return [BasicMotionGesturesHandler]::SINGLETON
        return $null
    }
    [object] jinit_BasicMotionGesturesHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_BasicMotionGesturesHandler()
        return $this
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $baseMotionGestureEventListener = $eventListenerInterface
        $baseMotionGestureEventListener.onMotionGestureEvent_1($eventObject)
    }
}


