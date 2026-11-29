# Generated Code Do Not Modify
# package org.allbinary.input.gyro

class OrientationMotionGestureFactory : JObject {
    [object] $LEFT = $null
    [object] $RIGHT = $null
    [object] $UP = $null
    [object] $DOWN = $null
    [object] $ROLL_LEFT = $null
    [object] $ROLL_RIGHT = $null
    static [object] $instance = $null

    static OrientationMotionGestureFactory() {
        [OrientationMotionGestureFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_OrientationMotionGestureFactory() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([OrientationMotionGestureFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [OrientationMotionGestureFactory]::instance = [OrientationMotionGestureFactory]::new().jinit_OrientationMotionGestureFactory_0()
        }
        return [OrientationMotionGestureFactory]::instance
        return $null
    }
    [object] jinit_OrientationMotionGestureFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_OrientationMotionGestureFactory()
        $MAX = [InputFactory]::getInstance_0().MAX
        $this.LEFT = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 20), 'Left Orient')
        $this.RIGHT = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 21), 'Right Orient')
        $this.UP = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 22), 'Up Orient')
        $this.DOWN = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 23), 'Down Orient')
        $this.ROLL_LEFT = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 24), 'Roll Left')
        $this.ROLL_RIGHT = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 25), 'Roll Right')
        return $this
    }
}


