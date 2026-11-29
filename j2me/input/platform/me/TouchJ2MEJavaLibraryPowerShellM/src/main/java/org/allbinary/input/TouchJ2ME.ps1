# Generated Code Do Not Modify
# package org.allbinary.input

class TouchJ2ME : JObject {
    [object] $logUtil = $null
    [object] $DEVICE_ID = 0
    [object] $motionRecognizer = $null

    [void] initFields_TouchJ2ME() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.DEVICE_ID = 0
        $this.motionRecognizer = [AllMotionRecognizer]::new().jinit_AllMotionRecognizer_0()
    }
    [object] jinit_TouchJ2ME_0() {
        $this.jinit_JObject_0()
        $this.initFields_TouchJ2ME()
        $motionGesturesHandler = $this.motionRecognizer.getMotionGestureRecognizer_0().getMotionGesturesHandler_0()
        $motionGesturesHandler.addListenerInterface_1([GameMotionGestureListener]::new().jinit_GameMotionGestureListener_1([MotionGestureReceiveInterfaceFactory]::getInstance_0()))
        return $this
    }
    [void] pointerDragged_2($x, $y) {
        try {
            $this.motionRecognizer.processDraggedMotionEvent_4($x, $y, $this.DEVICE_ID, 0)
        } catch {
            $jcaughtN68606 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68606, [Exception])) {
                $e = $jcaughtN68606
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'pointerDragged', $e)
            } else {
                throw $jcaughtN68606
            }
        }
    }
    [void] pointerPressed_2($x, $y) {
        try {
            $this.motionRecognizer.processStartMotionEvent_4($x, $y, $this.DEVICE_ID, 0)
        } catch {
            $jcaughtN68863 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68863, [Exception])) {
                $e = $jcaughtN68863
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'pointerPressed', $e)
            } else {
                throw $jcaughtN68863
            }
        }
    }
    [void] pointerReleased_2($x, $y) {
        try {
            $this.motionRecognizer.processEndMotionEvent_4($x, $y, $this.DEVICE_ID, 0)
        } catch {
            $jcaughtN69120 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69120, [Exception])) {
                $e = $jcaughtN69120
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'pointerReleased', $e)
            } else {
                throw $jcaughtN69120
            }
        }
    }
}


