# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer

class ScrolledMotionGesturesHandler : BasicEventHandler {
    static [object] $SINGLETON = $null

    static ScrolledMotionGesturesHandler() {
        [ScrolledMotionGesturesHandler]::SINGLETON = [ScrolledMotionGesturesHandler]::new().jinit_ScrolledMotionGesturesHandler_0()
    }

    [void] initFields_ScrolledMotionGesturesHandler() {
    }
    static [object] getInstance_0() {
        return [ScrolledMotionGesturesHandler]::SINGLETON
        return $null
    }
    [object] jinit_ScrolledMotionGesturesHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_ScrolledMotionGesturesHandler()
        return $this
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $baseMotionGestureEventListener = $eventListenerInterface
        $baseMotionGestureEventListener.onScrolledMotionGestureEvent_1($eventObject)
    }
}


