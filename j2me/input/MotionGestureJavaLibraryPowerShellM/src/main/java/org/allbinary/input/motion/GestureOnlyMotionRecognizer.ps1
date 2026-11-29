# Generated Code Do Not Modify
# package org.allbinary.input.motion

class GestureOnlyMotionRecognizer : MotionRecognizer {
    [object] $motionGestureRecognizer = $null
    [object] $id = 0
    static [object] $index = 0
    static [object] $pointCircularPool = $null

    static GestureOnlyMotionRecognizer() {
        [GestureOnlyMotionRecognizer]::pointCircularPool = [GPointCircularPool]::new().jinit_GPointCircularPool_1(40)
    }

    [void] initFields_GestureOnlyMotionRecognizer() {
    }
    [object] jinit_GestureOnlyMotionRecognizer_0() {
        $this.jinit_MotionRecognizer_0()
        $this.initFields_GestureOnlyMotionRecognizer()
        $this.id = ([GestureOnlyMotionRecognizer]::index++)
        $this.motionGestureRecognizer = [MotionGestureRecognizer]::new().jinit_MotionGestureRecognizer_1($this.id)
        return $this
    }
    [void] processStartMotionEvent_4($x, $y, $deviceId, $modifiers) {
        $point = [GestureOnlyMotionRecognizer]::pointCircularPool.getNextInstance_0()
        $point.setX_1($x)
        $point.setY_1($y)
        $this.motionGestureRecognizer.processPressedMotionEvent_3($point, $deviceId, $modifiers)
    }
    [void] processEndMotionEvent_4($x, $y, $deviceId, $modifiers) {
        $point = [GestureOnlyMotionRecognizer]::pointCircularPool.getNextInstance_0()
        $point.setX_1($x)
        $point.setY_1($y)
        $this.motionGestureRecognizer.processReleasedMotionEvent_3($point, $deviceId, $modifiers)
    }
    [void] processDraggedMotionEvent_4($x, $y, $deviceId, $modifiers) {
        $point = [GestureOnlyMotionRecognizer]::pointCircularPool.getNextInstance_0()
        $point.setX_1($x)
        $point.setY_1($y)
        $this.motionGestureRecognizer.processDraggedMotionEvent_3($point, $deviceId, $modifiers)
    }
}


