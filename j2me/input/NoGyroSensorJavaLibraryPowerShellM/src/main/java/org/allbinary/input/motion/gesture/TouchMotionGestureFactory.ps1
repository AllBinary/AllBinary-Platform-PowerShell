# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture

class TouchMotionGestureFactory : JObject {
    [object] $LEFT = $null
    [object] $RIGHT = $null
    [object] $UP = $null
    [object] $DOWN = $null
    [object] $PRESSED = $null
    [object] $RELEASED = $null
    [object] $DIAGONAL_DOWN_RIGHT = $null
    [object] $DIAGONAL_DOWN_LEFT = $null
    [object] $DIAGONAL_UP_RIGHT = $null
    [object] $DIAGONAL_UP_LEFT = $null
    [object] $SCROLL_UP = $null
    [object] $SCROLL_DOWN = $null
    [object] $NO_MOTION = $null
    [object] $LAST_MOTION = $null
    static [object] $instance = $null

    static TouchMotionGestureFactory() {
        [TouchMotionGestureFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_TouchMotionGestureFactory() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([TouchMotionGestureFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [TouchMotionGestureFactory]::instance = [TouchMotionGestureFactory]::new().jinit_TouchMotionGestureFactory_0()
        }
        return [TouchMotionGestureFactory]::instance
        return $null
    }
    [object] jinit_TouchMotionGestureFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TouchMotionGestureFactory()
        $MAX = [InputFactory]::getInstance_0().MAX
        $this.LEFT = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 3), 'Left Touch')
        $this.RIGHT = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 4), 'Right Touch')
        $this.UP = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 5), 'Up Touch')
        $this.DOWN = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 6), 'Down Touch')
        $this.PRESSED = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 7), 'Screen Press')
        $this.RELEASED = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 8), 'Released')
        $this.DIAGONAL_DOWN_RIGHT = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 9), 'Diagonal Dn R')
        $this.DIAGONAL_DOWN_LEFT = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 10), 'Diagonal Dn L')
        $this.DIAGONAL_UP_RIGHT = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 11), 'Diagonal Up R')
        $this.DIAGONAL_UP_LEFT = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 12), 'Diagonal Up L')
        $this.SCROLL_UP = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 13), 'Scroll Up')
        $this.SCROLL_DOWN = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 14), 'Scroll Down')
        $this.NO_MOTION = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 2), 'No Motion')
        $this.LAST_MOTION = [MotionGestureInput]::new().jinit_MotionGestureInput_2([JR]::i32($MAX - 19), 'Last Motion')
        return $this
    }
}


