# Generated Code Do Not Modify
# package org.allbinary.android.input.motion.api1

class GameInputMotionEventProcessorAPI1 : BaseGameInputMotionEventProcessor {
    [object] $logUtil = $null
    [object] $motionRecognizer = $null
    static [object] $instance = $null

    static GameInputMotionEventProcessorAPI1() {
        [GameInputMotionEventProcessorAPI1]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_GameInputMotionEventProcessorAPI1() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.motionRecognizer = [AllMotionRecognizer]::new().jinit_AllMotionRecognizer_0()
    }
    static [object] getInstance_0() {
        if (([JR]::eq([GameInputMotionEventProcessorAPI1]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [GameInputMotionEventProcessorAPI1]::instance = [GameInputMotionEventProcessorAPI1]::new().jinit_GameInputMotionEventProcessorAPI1_0()
        }
        return [GameInputMotionEventProcessorAPI1]::instance
        return $null
    }
    [object] jinit_GameInputMotionEventProcessorAPI1_0() {
        $this.jinit_BaseGameInputMotionEventProcessor_0()
        $this.initFields_GameInputMotionEventProcessorAPI1()
        return $this
    }
    [void] process_1($motionEvent) {
        try {
            $x = [JR]::d2i($motionEvent.getX_0())
            $y = [JR]::d2i($motionEvent.getY_0())
            $action = $motionEvent.getAction_0()
            if (([JR]::eq($action, [MotionEvent]::ACTION_DOWN))) {
                $this.motionRecognizer.processStartMotionEvent_4($x, $y, $motionEvent.getDeviceId_0(), 0)
            } elseif ((([JR]::eq($action, [MotionEvent]::ACTION_UP)) -or ([JR]::eq($action, [MotionEvent]::ACTION_CANCEL)))) {
                $this.motionRecognizer.processEndMotionEvent_4($x, $y, $motionEvent.getDeviceId_0(), 0)
            } elseif (([JR]::eq($action, [MotionEvent]::ACTION_MOVE))) {
                $this.motionRecognizer.processDraggedMotionEvent_4($x, $y, $motionEvent.getDeviceId_0(), 0)
            }
        } catch {
            $jcaughtN68502 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68502, [Exception])) {
                $e = $jcaughtN68502
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.PROCESS, $e)
            } else {
                throw $jcaughtN68502
            }
        }
    }
}


