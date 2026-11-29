# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer

class NullCompleteMotionGestureReceiver : JObject {
    static [string] $jinterfaces = ' CompleteMotionGestureListenerInterface '
    [object] $logUtil = $null

    [void] initFields_NullCompleteMotionGestureReceiver() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_NullCompleteMotionGestureReceiver_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullCompleteMotionGestureReceiver()
        $commonStrings = [CommonStrings]::getInstance_0()
        $this.logUtil.putF_3('Null Gesture Reciever', $this, $commonStrings.CONSTRUCTOR)
        return $this
    }
    [void] onMotionGestureCompleted_1($list) {
    }
}


