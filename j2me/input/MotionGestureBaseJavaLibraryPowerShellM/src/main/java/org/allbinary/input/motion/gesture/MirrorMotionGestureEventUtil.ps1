# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture

class MirrorMotionGestureEventUtil : JObject {
    [object] $motionEventCircularPool = $null
    static [object] $instance = $null

    static MirrorMotionGestureEventUtil() {
        [MirrorMotionGestureEventUtil]::instance = [MirrorMotionGestureEventUtil]::new().jinit_MirrorMotionGestureEventUtil_0()
    }

    [void] initFields_MirrorMotionGestureEventUtil() {
    }
    [object] jinit_MirrorMotionGestureEventUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_MirrorMotionGestureEventUtil()
        $this.motionEventCircularPool = [MotionEventCircularPool]::createPool_1([JInteger]::MAX_VALUE)
        return $this
    }
    [object] mirrorVerticle_2($motionGestureEvent, $halfWidth) {
        $event_ = $this.motionEventCircularPool.getInstance_1($motionGestureEvent.getMotionGesture_0())
        $previousNewX = $this.getNewX_2($motionGestureEvent.getPreviousPoint_0().getX_0(), $halfWidth)
        $currentNewX = $this.getNewX_2($motionGestureEvent.getCurrentPoint_0().getX_0(), $halfWidth)
        $pointFactory = [PointFactory]::getInstance_0()
        $mirroredPreviousPoint = $pointFactory.createXY_2($previousNewX, $motionGestureEvent.getPreviousPoint_0().getY_0())
        $mirroredCurrentPoint = $pointFactory.createXY_2($currentNewX, $motionGestureEvent.getCurrentPoint_0().getY_0())
        $event_.setPreviousPoint_1($mirroredPreviousPoint)
        $event_.setCurrentPoint_1($mirroredCurrentPoint)
        return $event_
        return $null
    }
    [object] getNewX_2($x, $halfWidth) {
        $newX = 0
        if (($x -gt $halfWidth)) {
            $newX = [JR]::i32($halfWidth - ([JR]::i32($x - $halfWidth)))
        } else {
            $newX = [JR]::i32($halfWidth + ([JR]::i32($halfWidth - $x)))
        }
        return $newX
        return $null
    }
    static [object] getInstance_0() {
        return [MirrorMotionGestureEventUtil]::instance
        return $null
    }
}


