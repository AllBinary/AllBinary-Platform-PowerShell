# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture

class MotionGestureRecognizer : JObject {
    [object] $logUtil = $null
    [object] $j2seMath = $null
    [object] $origin = $null
    [object] $previous = $null
    [object] $intermediate = $null
    [object] $line = $null
    [object] $motionGesturesHandler = $null
    [object] $movedMotionGesturesHandler = $null
    [object] $scrolledMotionGesturesHandler = $null
    [object] $motionEventCircularPool = $null

    [void] initFields_MotionGestureRecognizer() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.j2seMath = [J2SEMath]::getInstance_0()
        $this.origin = [PointFactory]::getInstance_0().ZERO_ZERO
        $this.previous = $this.origin
        $this.intermediate = $this.origin
        $this.line = [Line]::new().jinit_Line_2($this.origin, $this.origin)
    }
    [object] jinit_MotionGestureRecognizer_1($id) {
        $this.jinit_JObject_0()
        $this.initFields_MotionGestureRecognizer()
        $this.motionEventCircularPool = [MotionEventCircularPool]::createPool_1($id)
        $motionGesturesHandler_l = [BasicEventHandler]::new().jinit_BasicEventHandler_0()
        $movedMotionGesturesHandler_l = $motionGesturesHandler_l
        $scrolledMotionGesturesHandler_l = $motionGesturesHandler_l
        try {
            $motionGesturesHandler_l = [BasicMotionGesturesHandler]::getInstance_0()
            $movedMotionGesturesHandler_l = [MovedMotionGesturesHandler]::getInstance_0()
            $scrolledMotionGesturesHandler_l = [ScrolledMotionGesturesHandler]::getInstance_0()
        } catch {
            $jcaughtN68663 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68663, [Exception])) {
                $e = $jcaughtN68663
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.CONSTRUCTOR, $e)
            } else {
                throw $jcaughtN68663
            }
        }
        $this.motionGesturesHandler = $motionGesturesHandler_l
        $this.movedMotionGesturesHandler = $movedMotionGesturesHandler_l
        $this.scrolledMotionGesturesHandler = $scrolledMotionGesturesHandler_l
        return $this
    }
    [object] processPressedMotionEvent_3($current, $deviceId, $button) {
        $this.intermediate = $this.origin
        $this.previous = $this.origin
        $event_ = $this.motionEventCircularPool.getInstance_1([TouchMotionGestureFactory]::getInstance_0().PRESSED)
        $event_.setPreviousPoint_1($this.previous)
        $event_.setCurrentPoint_1($current)
        $this.motionGesturesHandler.fireEvent_1($event_)
        return $true
        return $null
    }
    [object] processReleasedMotionEvent_3($current, $deviceId, $button) {
        $event_ = $this.motionEventCircularPool.getInstance_1([TouchMotionGestureFactory]::getInstance_0().RELEASED)
        $event_.setPreviousPoint_1($this.previous)
        $event_.setCurrentPoint_1($current)
        $this.motionGesturesHandler.fireEvent_1($event_)
        return $true
        return $null
    }
    [void] processDraggedMotionEvent_3($current, $deviceId, $buttonMask) {
        if ((([JR]::eq($this.previous, $this.origin)) -or ([JR]::eq($this.intermediate, $this.origin)))) {
            $this.previous = $current
            $this.intermediate = $current
            return
        }
        $this.line.setP1_1($this.previous)
        $this.line.setP2_1($current)
        $minimumMotionGesture = [MotionGestureConfigurationFactory]::getInstance_0().getMinimumMotionGesture_0()
        if ((($this.j2seMath.abs_1([JR]::f32($this.line.getDeltaX_0())) -lt [JR]::f32($minimumMotionGesture)) -and ($this.j2seMath.abs_1([JR]::f32($this.line.getDeltaY_0())) -lt [JR]::f32($minimumMotionGesture)))) {
            $this.intermediate = $current
            return
        }
        $gradient = $this.line.getGradient_0()
        $absGradient = [double]($this.j2seMath.abs_1([JR]::f32($gradient)))
        $conf = [MotionGestureConfigurationFactory]::getInstance_0()
        $touchMotionGestureFactory = [TouchMotionGestureFactory]::getInstance_0()
        $newMotionGesture = $touchMotionGestureFactory.NO_MOTION
        $diagonalToleranceHigher = 12.0
        $diagonalToleranceLower = 12.0
        if ($conf.isDiagonalMotionGestureAllowed_0()) {
            $diagonalToleranceHigher = [double](([JR]::i32(90 - $conf.getDiagonalTolerance_0())))
            $diagonalToleranceLower = [double]($conf.getDiagonalTolerance_0())
        }
        if (($absGradient -gt [JMath]::tan_1([JMath]::toRadians_1($diagonalToleranceHigher)))) {
            if (($this.line.getDeltaY_0() -gt 0.0)) {
                $newMotionGesture = $touchMotionGestureFactory.UP
            } else {
                $newMotionGesture = $touchMotionGestureFactory.DOWN
            }
        } else {
            if (($absGradient -lt [JMath]::tan_1([JMath]::toRadians_1($diagonalToleranceLower)))) {
                if (($this.line.getDeltaX_0() -gt 0.0)) {
                    $newMotionGesture = $touchMotionGestureFactory.LEFT
                } else {
                    $newMotionGesture = $touchMotionGestureFactory.RIGHT
                }
            } else {
                if (($gradient -gt 0.0)) {
                    if (($this.line.getDeltaX_0() -gt 0.0)) {
                        $newMotionGesture = $touchMotionGestureFactory.DIAGONAL_UP_LEFT
                    } else {
                        $newMotionGesture = $touchMotionGestureFactory.DIAGONAL_DOWN_RIGHT
                    }
                } else {
                    if (($this.line.getDeltaX_0() -gt 0.0)) {
                        $newMotionGesture = $touchMotionGestureFactory.DIAGONAL_DOWN_LEFT
                    } else {
                        $newMotionGesture = $touchMotionGestureFactory.DIAGONAL_UP_RIGHT
                    }
                }
            }
        }
        $this.previous = $current
        $this.intermediate = $current
        $event_ = $this.motionEventCircularPool.getInstance_1($newMotionGesture)
        $event_.setPreviousPoint_1($this.previous)
        $event_.setCurrentPoint_1($current)
        $this.motionGesturesHandler.fireEvent_1($event_)
        return
    }
    [object] processMovedMotionEvent_3($current, $deviceId, $button) {
        $event_ = $this.motionEventCircularPool.getInstance_1([TouchMotionGestureFactory]::getInstance_0().NO_MOTION)
        $event_.setPreviousPoint_1($this.previous)
        $event_.setCurrentPoint_1($current)
        $this.movedMotionGesturesHandler.fireEvent_1($event_)
        return $true
        return $null
    }
    [object] processScrolledMotionEvent_3($current, $deviceId, $button) {
        $touchMotionGestureFactory = [TouchMotionGestureFactory]::getInstance_0()
        $newMotionGesture = $touchMotionGestureFactory.NO_MOTION
        if (($button -gt 0)) {
            $newMotionGesture = $touchMotionGestureFactory.SCROLL_UP
        } elseif (($button -lt 0)) {
            $newMotionGesture = $touchMotionGestureFactory.SCROLL_DOWN
        }
        $event_ = $this.motionEventCircularPool.getInstance_1($newMotionGesture)
        $event_.setPreviousPoint_1($this.previous)
        $event_.setCurrentPoint_1($current)
        $this.scrolledMotionGesturesHandler.fireEvent_1($event_)
        return $true
        return $null
    }
    [object] getMotionGesturesHandler_0() {
        return $this.motionGesturesHandler
        return $null
    }
}


