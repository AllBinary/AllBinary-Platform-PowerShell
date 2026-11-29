# Generated Code Do Not Modify
# package org.allbinary.android.input.motion.api5

class GameInputMotionEventProcessorAPI5 : BaseGameInputMotionEventProcessor {
    [object] $logUtil = $null
    [object] $displayInfo = $null
    [object] $motionRecognizerArray = $null
    [object] $TOTAL_MINUS_ONE = 0
    static [object] $instance = $null

    static GameInputMotionEventProcessorAPI5() {
        [GameInputMotionEventProcessorAPI5]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_GameInputMotionEventProcessorAPI5() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.displayInfo = [DisplayInfoSingleton]::getInstance_0()
    }
    static [object] getInstance_0() {
        if (([JR]::eq([GameInputMotionEventProcessorAPI5]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [GameInputMotionEventProcessorAPI5]::instance = [GameInputMotionEventProcessorAPI5]::new().jinit_GameInputMotionEventProcessorAPI5_0()
        }
        return [GameInputMotionEventProcessorAPI5]::instance
        return $null
    }
    [object] jinit_GameInputMotionEventProcessorAPI5_0() {
        $this.jinit_BaseGameInputMotionEventProcessor_0()
        $this.initFields_GameInputMotionEventProcessorAPI5()
        $size = [GameInputMotionInfoAPI5]::getInstance_0().MAX_POINTERS
        $this.motionRecognizerArray = [object[]]::new($size)
        $this.TOTAL_MINUS_ONE = $size
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.motionRecognizerArray[$index] = [AllMotionRecognizer]::new().jinit_AllMotionRecognizer_0()
        }
        return $this
    }
    [object] isValid_1($pointerId) {
        if (($pointerId -gt $this.TOTAL_MINUS_ONE)) {
            $message = 'Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: '
            [ForcedLogUtil]::log_2(($message + [JR]::str($pointerId)), $this)
            return $false
        } else {
            return $true
        }
        return $null
    }
    [void] process_1($motionEvent) {
        try {
            $action = $motionEvent.getAction_0()
            $total = $this.motionRecognizerArray.Length
            if (($total -gt $motionEvent.getPointerCount_0())) {
                $total = $motionEvent.getPointerCount_0()
            } else {
                $message = 'Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): '
                [ForcedLogUtil]::log_2(($message + [JR]::str($motionEvent.getPointerCount_0())), $this)
            }
            $totalMinusOne = [JR]::i32($total - 1)
            if (([JR]::eq($action, [MotionEvent]::ACTION_DOWN))) {
                $pointerIndex = $totalMinusOne
                for (; ($pointerIndex -ge 0); $pointerIndex--) {
                    $pointerId = $motionEvent.getPointerId_1($pointerIndex)
                    if ($this.isValid_1($pointerId)) {
                        $scalableListener = $this.displayInfo.getScalableListener_0()
                        $x = [JR]::d2i((((($motionEvent.getX_1($pointerIndex) - $this.displayInfo.getLeft_0())) / $scalableListener.getRatio_1($this.displayInfo.getRatio_0()))))
                        $y = [JR]::d2i((((($motionEvent.getY_1($pointerIndex) - $this.displayInfo.getTop_0())) / $scalableListener.getRatio_1($this.displayInfo.getRatio_0()))))
                        $this.motionRecognizerArray[$pointerId].processStartMotionEvent_4($x, $y, $motionEvent.getDeviceId_0(), 0)
                    }
                }
            } elseif ((([JR]::eq($action, [MotionEvent]::ACTION_UP)) -or ([JR]::eq($action, [MotionEvent]::ACTION_CANCEL)))) {
                $pointerIndex = $totalMinusOne
                for (; ($pointerIndex -ge 0); $pointerIndex--) {
                    $pointerId = $motionEvent.getPointerId_1($pointerIndex)
                    if ($this.isValid_1($pointerId)) {
                        $scalableListener = $this.displayInfo.getScalableListener_0()
                        $x = [JR]::d2i((((($motionEvent.getX_1($pointerIndex) - $this.displayInfo.getLeft_0())) / $scalableListener.getRatio_1($this.displayInfo.getRatio_0()))))
                        $y = [JR]::d2i((((($motionEvent.getY_1($pointerIndex) - $this.displayInfo.getTop_0())) / $scalableListener.getRatio_1($this.displayInfo.getRatio_0()))))
                        $this.motionRecognizerArray[$pointerId].processEndMotionEvent_4($x, $y, $motionEvent.getDeviceId_0(), 0)
                    }
                }
            } elseif (([JR]::eq($action, [MotionEvent]::ACTION_MOVE))) {
                $pointerIndex = $totalMinusOne
                for (; ($pointerIndex -ge 0); $pointerIndex--) {
                    $pointerId = $motionEvent.getPointerId_1($pointerIndex)
                    if ($this.isValid_1($pointerId)) {
                        $scalableListener = $this.displayInfo.getScalableListener_0()
                        $x = [JR]::d2i((((($motionEvent.getX_1($pointerIndex) - $this.displayInfo.getLeft_0())) / $scalableListener.getRatio_1($this.displayInfo.getRatio_0()))))
                        $y = [JR]::d2i((((($motionEvent.getY_1($pointerIndex) - $this.displayInfo.getTop_0())) / $scalableListener.getRatio_1($this.displayInfo.getRatio_0()))))
                        $this.motionRecognizerArray[$pointerId].processDraggedMotionEvent_4($x, $y, $motionEvent.getDeviceId_0(), 0)
                    }
                }
            }
        } catch {
            $jcaughtN69958 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69958, [Exception])) {
                $e = $jcaughtN69958
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.PROCESS, $e)
            } else {
                throw $jcaughtN69958
            }
        }
    }
}


