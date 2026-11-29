# Generated Code Do Not Modify
# package org.allbinary.android.input.motion

class TrackballGameInputMotionEventProcessor : MotionEventProcessor {
    [object] $logUtil = $null
    [object] $listener = $null
    [object] $commonStrings = $null
    static [object] $PROCESSOR = $null

    static TrackballGameInputMotionEventProcessor() {
        [TrackballGameInputMotionEventProcessor]::PROCESSOR = [TrackballGameInputMotionEventProcessor]::new().jinit_TrackballGameInputMotionEventProcessor_0()
    }

    [void] initFields_TrackballGameInputMotionEventProcessor() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.listener = [SingleKeyPressGameKeyFromMotionGestureEventListener]::new().jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [TrackballGameInputMotionEventProcessor]::PROCESSOR
        return $null
    }
    [object] jinit_TrackballGameInputMotionEventProcessor_0() {
        $this.jinit_MotionEventProcessor_0()
        $this.initFields_TrackballGameInputMotionEventProcessor()
        return $this
    }
    [void] process_1($motionEvent) {
        try {
            $x = $motionEvent.getX_0()
            $y = $motionEvent.getY_0()
            if (($x -lt 0.0)) {
                $this.listener.onCompleteMotionGestureInputEvent_1([LeftTrackballInputToGameKeyEventAction]::getInstance_0())
            } elseif (($x -gt 0.0)) {
                $this.listener.onCompleteMotionGestureInputEvent_1([RightTrackballInputToGameKeyEventAction]::getInstance_0())
            }
            if (($y -lt 0.0)) {
                $this.listener.onCompleteMotionGestureInputEvent_1([UpTrackballInputToGameKeyEventAction]::getInstance_0())
            } elseif (($y -gt 0.0)) {
                $this.listener.onCompleteMotionGestureInputEvent_1([DownTrackballInputToGameKeyEventAction]::getInstance_0())
            }
        } catch {
            $jcaughtN68671 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68671, [Exception])) {
                $e = $jcaughtN68671
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.PROCESS, $e)
            } else {
                throw $jcaughtN68671
            }
        }
    }
}


