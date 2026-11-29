# Generated Code Do Not Modify
# package org.allbinary.input.motion

class CompleteMotionGestureInputToGameMotionGestureInput : JObject {
    [object] $commonStrings = $null
    static [object] $instance = $null

    static CompleteMotionGestureInputToGameMotionGestureInput() {
        [CompleteMotionGestureInputToGameMotionGestureInput]::instance = [CompleteMotionGestureInputToGameMotionGestureInput]::new().jinit_CompleteMotionGestureInputToGameMotionGestureInput_0()
    }

    [void] initFields_CompleteMotionGestureInputToGameMotionGestureInput() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }

    [object] jinit_CompleteMotionGestureInputToGameMotionGestureInput_0() {
        $this.jinit_JObject_0()
        $this.initFields_CompleteMotionGestureInputToGameMotionGestureInput()
        return $this
    }
    static [object] getInstance_0() {
        return [CompleteMotionGestureInputToGameMotionGestureInput]::instance
        return $null
    }
    [void] init_0() {
        [PreLogUtil]::put_3('No Touch Button = No Compound Motion Gestures', $this, $this.commonStrings.INIT)
    }
}


