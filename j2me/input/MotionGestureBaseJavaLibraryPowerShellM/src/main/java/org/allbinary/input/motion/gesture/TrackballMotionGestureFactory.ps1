# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture

class TrackballMotionGestureFactory : JObject {
    [object] $LEFT = $null
    [object] $RIGHT = $null
    [object] $UP = $null
    [object] $DOWN = $null
    static [object] $instance = $null

    static TrackballMotionGestureFactory() {
        [TrackballMotionGestureFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_TrackballMotionGestureFactory() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([TrackballMotionGestureFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [TrackballMotionGestureFactory]::instance = [TrackballMotionGestureFactory]::new().jinit_TrackballMotionGestureFactory_0()
        }
        return [TrackballMotionGestureFactory]::instance
        return $null
    }
    [object] jinit_TrackballMotionGestureFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TrackballMotionGestureFactory()
        $MAX = [InputFactory]::getInstance_0().MAX
        $this.LEFT = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 26), 'L Trackball')
        $this.RIGHT = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 27), 'R Trackball')
        $this.UP = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 28), 'Up Trackball')
        $this.DOWN = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 29), 'D Trackball')
        return $this
    }
}


