# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer

class GameMotionGestureListener : JObject {
    static [string] $jinterfaces = ' MotionGestureEventListener '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $motionGestureCollection = $null
    [object] $touchGestureCollection = $null
    [object] $signed = $null

    [void] initFields_GameMotionGestureListener() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.motionGestureCollection = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.touchGestureCollection = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_GameMotionGestureListener_1($signed_l) {
        $this.jinit_JObject_0()
        $this.initFields_GameMotionGestureListener()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $this.signed = $signed_l
        return $this
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2($this.commonStrings.NOT_IMPLEMENTED, $this)
    }
    [void] onUpMotionGestureEvent_1($ev) {
        $this.onMotionGestureEvent_1($ev)
    }
    [void] onDownMotionGestureEvent_1($ev) {
        $this.onMotionGestureEvent_1($ev)
    }
    [void] onLeftMotionGestureEvent_1($ev) {
        $this.onMotionGestureEvent_1($ev)
    }
    [void] onRightMotionGestureEvent_1($ev) {
        $this.onMotionGestureEvent_1($ev)
    }
    [void] onDiagonalDownRightMotionGestureEvent_1($ev) {
        $this.onMotionGestureEvent_1($ev)
    }
    [void] onDiagonalDownLeftMotionGestureEvent_1($ev) {
        $this.onMotionGestureEvent_1($ev)
    }
    [void] onDiagonalUpRightMotionGestureEvent_1($ev) {
        $this.onMotionGestureEvent_1($ev)
    }
    [void] onDiagonalUpLeftMotionGestureEvent_1($ev) {
        $this.onMotionGestureEvent_1($ev)
    }
    [void] onPressedMotionGestureEvent_1($ev) {
        $this.touchGestureCollection.add_1($ev.getMotionGesture_0())
    }
    [void] released_1($ev) {
        try {
            $this.touchGestureCollection.add_1($ev.getMotionGesture_0())
            $this.signed.onMotionGestureCompleted_1($this.touchGestureCollection)
            $this.touchGestureCollection.clear_0()
        } catch {
            $jcaughtN68769 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68769, [Exception])) {
                $e = $jcaughtN68769
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.commonStrings.EXCEPTION_LABEL)
            $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($ev.getMotionGesture_0()))
            $this.logUtil.put_4($stringBuffer.toString_0(), $this, 'release', $e)
            } else {
                throw $jcaughtN68769
            }
        }
    }
    [void] onScrolledMotionGestureEvent_1($motionGestureEvent) {
    }
    [void] onMotionGestureEvent_1($ev) {
        try {
            $motionGestureInput = $ev.getMotionGesture_0()
            if (([JR]::eq($motionGestureInput, [TouchMotionGestureFactory]::getInstance_0().PRESSED))) {
                $this.onPressedMotionGestureEvent_1($ev)
            } elseif (([JR]::eq($motionGestureInput, [TouchMotionGestureFactory]::getInstance_0().RELEASED))) {
                $this.released_1($ev)
            } else {
                $this.motionGestureCollection.add_1($motionGestureInput)
                $this.signed.onMotionGestureCompleted_1($this.motionGestureCollection)
                $this.motionGestureCollection.clear_0()
                $this.touchGestureCollection.clear_0()
            }
        } catch {
            $jcaughtN69236 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69236, [Exception])) {
                $e = $jcaughtN69236
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.commonStrings.EXCEPTION_LABEL)
            $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($ev.getMotionGesture_0()))
            $this.logUtil.put_4($stringBuffer.toString_0(), $this, 'onMotionGestureEvent', $e)
            } else {
                throw $jcaughtN69236
            }
        }
    }
}


