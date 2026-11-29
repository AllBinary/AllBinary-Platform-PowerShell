# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer

class MotionEventCircularPool : JObject {
    [object] $MIN = 0
    [object] $eventPool = $null

    [void] initFields_MotionEventCircularPool() {
        $this.MIN = [TouchMotionGestureFactory]::getInstance_0().LAST_MOTION.getId_0()
        $this.eventPool = [AllBinaryEventCircularPool]::new().jinit_AllBinaryEventCircularPool_1([JR]::i32(([JR]::i32([InputFactory]::getInstance_0().MAX - 1)) - $this.MIN))
    }
    static [object] createPool_1($id) {
        return [MotionEventCircularPool]::new().jinit_MotionEventCircularPool_1($id)
        return $null
    }
    [object] jinit_MotionEventCircularPool_1($id) {
        $this.jinit_JObject_0()
        $this.initFields_MotionEventCircularPool()
        $this.eventPool.initAllBinaryEventCircularPool_1([MotionEventFactory]::new().jinit_MotionEventFactory_2($this.eventPool, $id))
        return $this
    }
    [object] getInstance_1($motionGestureInput) {
        return $this.eventPool.getInstance_1([JR]::i32($motionGestureInput.getId_0() - $this.MIN))
        return $null
    }
}


