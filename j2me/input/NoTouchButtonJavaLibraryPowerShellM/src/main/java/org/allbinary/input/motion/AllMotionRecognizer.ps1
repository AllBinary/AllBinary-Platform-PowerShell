# Generated Code Do Not Modify
# package org.allbinary.input.motion

class AllMotionRecognizer : JObject {
    [object] $id = 0
    static [object] $index = 0

    [void] initFields_AllMotionRecognizer() {
    }
    [object] jinit_AllMotionRecognizer_0() {
        $this.jinit_JObject_0()
        $this.initFields_AllMotionRecognizer()
        $this.id = ([AllMotionRecognizer]::index++)
        return $this
    }
    [void] processStartMotionEvent_4($x, $y, $deviceId, $modifiers) {
    }
    [void] processEndMotionEvent_4($x, $y, $deviceId, $modifiers) {
    }
    [void] processDraggedMotionEvent_4($x, $y, $deviceId, $modifiers) {
    }
    [void] processMovedMotionEvent_4($x, $y, $deviceId, $modifiers) {
    }
    [void] processScrolledMotionEvent_4($x, $y, $deviceId, $modifiers) {
    }
    [object] getId_0() {
        return $this.id
        return $null
    }
}


