# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer

class ReleaseControlledMotionGestureListener : JObject {
    static [string] $jinterfaces = ' MotionGestureEventListener '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $currentMotionGesture = $null
    [object] $isMouseGestureOccurring = $false
    [object] $motionGestureCollection = $null
    [object] $signed = $null

    [void] initFields_ReleaseControlledMotionGestureListener() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.currentMotionGesture = [TouchMotionGestureFactory]::getInstance_0().NO_MOTION
        $this.isMouseGestureOccurring = $false
        $this.motionGestureCollection = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_ReleaseControlledMotionGestureListener_1($signed_l) {
        $this.jinit_JObject_0()
        $this.initFields_ReleaseControlledMotionGestureListener()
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
        $this.isMouseGestureOccurring = $true
        $this.currentMotionGesture = [TouchMotionGestureFactory]::getInstance_0().NO_MOTION
        $this.onMotionGestureEvent_1($ev)
    }
    [void] onScrolledMotionGestureEvent_1($motionGestureEvent) {
    }
    [void] released_1($ev) {
        try {
            if (($this.isMouseGestureOccurring -eq $false)) {
                return
            }
            $this.isMouseGestureOccurring = $false
            $this.signed.onMotionGestureCompleted_1($this.motionGestureCollection)
            $this.motionGestureCollection.clear_0()
        } catch {
            $jcaughtN69989 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69989, [Exception])) {
                $e = $jcaughtN69989
            $this.logUtil.put_4([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonStrings.EXCEPTION_LABEL).append_1([StringUtil]::getInstance_0().toString_1($ev.getMotionGesture_0())).toString_0(), $this, 'release', $e)
            } else {
                throw $jcaughtN69989
            }
        }
    }
    [void] onMotionGestureEvent_1($ev) {
        if (($this.isMouseGestureOccurring -eq $false)) {
            return
        }
        $motionGestureInput = $ev.getMotionGesture_0()
        if (([JR]::eq($motionGestureInput, [TouchMotionGestureFactory]::getInstance_0().PRESSED))) {
            $this.onPressedMotionGestureEvent_1($ev)
        } elseif (([JR]::eq($motionGestureInput, [TouchMotionGestureFactory]::getInstance_0().RELEASED))) {
            $this.released_1($ev)
        } else {
            if ((-not [JR]::eq($this.currentMotionGesture, $motionGestureInput))) {
                $this.currentMotionGesture = $motionGestureInput
                $this.motionGestureCollection.add_1($ev.getMotionGesture_0())
            }
        }
    }
}


