# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer

class MotionEventFactory : JObject {
    static [string] $jinterfaces = ' AllBinaryEventObjectFactoryInterface '
    [object] $source = $null
    [object] $id = 0
    static [object] $index = 0

    [void] initFields_MotionEventFactory() {
    }
    [object] jinit_MotionEventFactory_2($source_l, $id_l) {
        $this.jinit_JObject_0()
        $this.initFields_MotionEventFactory()
        $this.source = $source_l
        $this.id = $id_l
        [MotionEventFactory]::index = [TouchMotionGestureFactory]::getInstance_0().LAST_MOTION.getId_0()
        return $this
    }
    [object] getInstance_0() {
        $inputFactory = [InputFactory]::getInstance_0()
        $input_ = $inputFactory.getInstanceById_1(([MotionEventFactory]::index++))
        if (([JR]::eq($input_, $inputFactory.NO_INPUT))) {
            return [MotionGestureEvent]::new().jinit_MotionGestureEvent_3($this.source, $this.id, [TouchMotionGestureFactory]::getInstance_0().NO_MOTION)
        } else {
            return [MotionGestureEvent]::new().jinit_MotionGestureEvent_3($this.source, $this.id, $input_)
        }
        return $null
    }
}


