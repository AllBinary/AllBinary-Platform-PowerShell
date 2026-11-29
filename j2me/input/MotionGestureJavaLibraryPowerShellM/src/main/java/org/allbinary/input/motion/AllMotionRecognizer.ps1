# Generated Code Do Not Modify
# package org.allbinary.input.motion

class AllMotionRecognizer : MotionRecognizer {
    [object] $logUtil = $null
    [object] $motionGestureRecognizer = $null
    [object] $touchButtonProcessing = $false
    [object] $touchButtonRecognizer = $null
    [object] $id = 0
    [object] $lastX = 0
    [object] $lastY = 0
    static [object] $index = 0
    static [object] $pointCircularPool = $null

    static AllMotionRecognizer() {
        [AllMotionRecognizer]::pointCircularPool = [GPointCircularPool]::new().jinit_GPointCircularPool_1(40)
    }

    [void] initFields_AllMotionRecognizer() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.touchButtonProcessing = $false
    }
    [object] jinit_AllMotionRecognizer_0() {
        $this.jinit_MotionRecognizer_0()
        $this.initFields_AllMotionRecognizer()
        $this.id = ([AllMotionRecognizer]::index++)
        $this.motionGestureRecognizer = [MotionGestureRecognizer]::new().jinit_MotionGestureRecognizer_1($this.id)
        $this.touchButtonRecognizer = [TouchButtonRecognizer]::new().jinit_TouchButtonRecognizer_0()
        return $this
    }
    [void] processStartMotionEvent_4($x, $y, $deviceId, $modifiers) {
        if ($this.touchButtonRecognizer.pressTouchButtonInput_3($x, $y, $deviceId)) {
            $this.touchButtonProcessing = $true
        }
        if ((-not $this.touchButtonProcessing)) {
            $point = [AllMotionRecognizer]::pointCircularPool.getNextInstance_0()
            $point.setX_1($x)
            $point.setY_1($y)
            $this.motionGestureRecognizer.processPressedMotionEvent_3($point, $deviceId, $modifiers)
        }
    }
    [void] processEndMotionEvent_4($x, $y, $deviceId, $modifiers) {
        if ($this.touchButtonRecognizer.releaseTouchButtonInput_3($x, $y, $deviceId)) {
        }
        if ((-not $this.touchButtonProcessing)) {
            $point = [AllMotionRecognizer]::pointCircularPool.getNextInstance_0()
            $point.setX_1($x)
            $point.setY_1($y)
            $this.motionGestureRecognizer.processReleasedMotionEvent_3($point, $deviceId, $modifiers)
        }
        if ($this.touchButtonProcessing) {
            $this.touchButtonProcessing = $false
        }
    }
    [void] processDraggedMotionEvent_4($x, $y, $deviceId, $modifiers) {
        if ($this.touchButtonProcessing) {
            $this.touchButtonRecognizer.pressTouchButtonInput_3($x, $y, $deviceId)
        }
        if ((-not $this.touchButtonProcessing)) {
            $point = [AllMotionRecognizer]::pointCircularPool.getNextInstance_0()
            $point.setX_1($x)
            $point.setY_1($y)
            $this.motionGestureRecognizer.processDraggedMotionEvent_3($point, $deviceId, $modifiers)
        }
    }
    [void] processMovedMotionEvent_4($x, $y, $deviceId, $modifiers) {
        if ((($x -ne $this.lastX) -or ($y -ne $this.lastY))) {
            $this.lastX = $x
            $this.lastY = $y
            $point = [AllMotionRecognizer]::pointCircularPool.getNextInstance_0()
            $point.setX_1($x)
            $point.setY_1($y)
            $this.motionGestureRecognizer.processMovedMotionEvent_3($point, $deviceId, $modifiers)
        }
    }
    [void] processScrolledMotionEvent_4($x, $y, $deviceId, $modifiers) {
        $point = [AllMotionRecognizer]::pointCircularPool.getNextInstance_0()
        $point.setX_1($x)
        $point.setY_1($y)
        $this.motionGestureRecognizer.processScrolledMotionEvent_3($point, $deviceId, $modifiers)
    }
    [object] getMotionGestureRecognizer_0() {
        return $this.motionGestureRecognizer
        return $null
    }
}


