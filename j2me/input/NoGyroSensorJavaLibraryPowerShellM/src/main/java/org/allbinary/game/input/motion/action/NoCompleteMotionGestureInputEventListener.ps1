# Generated Code Do Not Modify
# package org.allbinary.game.input.motion.action

class NoCompleteMotionGestureInputEventListener : JObject {
    static [string] $jinterfaces = ' CompleteMotionGestureInputEventListenerInterface '
    static [object] $instance = $null

    static NoCompleteMotionGestureInputEventListener() {
        [NoCompleteMotionGestureInputEventListener]::instance = [NoCompleteMotionGestureInputEventListener]::new().jinit_NoCompleteMotionGestureInputEventListener_0()
    }

    [void] initFields_NoCompleteMotionGestureInputEventListener() {
    }
    [object] jinit_NoCompleteMotionGestureInputEventListener_0() {
        $this.jinit_JObject_0()
        $this.initFields_NoCompleteMotionGestureInputEventListener()
        return $this
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onCompleteMotionGestureInputEvent_1($completeMotionGestureInputEvent) {
    }
    static [object] getInstance_0() {
        return [NoCompleteMotionGestureInputEventListener]::instance
        return $null
    }
}


