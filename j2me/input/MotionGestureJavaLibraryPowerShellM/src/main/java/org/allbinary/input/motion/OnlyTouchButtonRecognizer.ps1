# Generated Code Do Not Modify
# package org.allbinary.input.motion

class OnlyTouchButtonRecognizer : MotionRecognizer {
    [object] $touchButtonRecognizer = $null
    [object] $touchButtonProcessing = $false

    [void] initFields_OnlyTouchButtonRecognizer() {
        $this.touchButtonProcessing = $false
    }
    [object] jinit_OnlyTouchButtonRecognizer_0() {
        $this.jinit_MotionRecognizer_0()
        $this.initFields_OnlyTouchButtonRecognizer()
        $this.touchButtonRecognizer = [TouchButtonRecognizer]::new().jinit_TouchButtonRecognizer_0()
        return $this
    }
    [void] processStartMotionEvent_4($x, $y, $deviceId, $modifiers) {
        if ($this.touchButtonRecognizer.pressTouchButtonInput_3($x, $y, $deviceId)) {
            $this.touchButtonProcessing = $true
        }
    }
    [void] processEndMotionEvent_4($x, $y, $deviceId, $modifiers) {
        if ($this.touchButtonProcessing) {
            $this.touchButtonProcessing = $false
        }
        if ($this.touchButtonRecognizer.releaseTouchButtonInput_3($x, $y, $deviceId)) {
            return
        }
    }
    [void] processDraggedMotionEvent_4($x, $y, $deviceId, $modifiers) {
        if ($this.touchButtonProcessing) {
            $this.touchButtonRecognizer.pressTouchButtonInput_3($x, $y, $deviceId)
        }
    }
}


