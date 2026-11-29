# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture

class MotionGestureInput : Input {

    [void] initFields_MotionGestureInput() {
    }
    [object] jinit_MotionGestureInput_2($id_l, $name_l) {
        $this.jinit_Input_2($id_l, $name_l)
        $this.initFields_MotionGestureInput()
        $inputFactory = [InputFactory]::getInstance_0()
        $inputFactory.add_2($this.getId_0(), $this)
        return $this
    }
}


