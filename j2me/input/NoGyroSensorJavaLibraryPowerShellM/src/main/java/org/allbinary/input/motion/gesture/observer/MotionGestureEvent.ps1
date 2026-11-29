# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer

class MotionGestureEvent : AllBinaryEventObject {
    [object] $motionGesture = $null
    [object] $id = 0
    [object] $previousPoint = $null
    [object] $currentPoint = $null
    [object] $commonLabels = $null
    static [object] $PREVIOUS = ' Previous: '
    static [object] $HASHCODE = ' hashcode: '

    [void] initFields_MotionGestureEvent() {
        $this.motionGesture = [TouchMotionGestureFactory]::getInstance_0().NO_MOTION
        $this.previousPoint = [PointFactory]::getInstance_0().ZERO_ZERO
        $this.currentPoint = [PointFactory]::getInstance_0().ZERO_ZERO
        $this.commonLabels = [CommonLabels]::getInstance_0()
    }
    [object] jinit_MotionGestureEvent_3($source_l, $id_l, $motionGesture_l) {
        $this.jinit_AllBinaryEventObject_1($source_l)
        $this.initFields_MotionGestureEvent()
        $this.id = $id_l
        $this.setMotionGesture_1($motionGesture_l)
        return $this
    }
    [object] getMotionGesture_0() {
        return $this.motionGesture
        return $null
    }
    [void] setMotionGesture_1($motionGesture_l) {
        $this.motionGesture = $motionGesture_l
    }
    [object] getPreviousPoint_0() {
        return $this.previousPoint
        return $null
    }
    [void] setPreviousPoint_1($previousPoint_l) {
        $this.previousPoint = $previousPoint_l
    }
    [object] getCurrentPoint_0() {
        return $this.currentPoint
        return $null
    }
    [void] setCurrentPoint_1($currentPoint_l) {
        $this.currentPoint = $currentPoint_l
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringUtil = [StringUtil]::getInstance_0()
        $stringBuffer.append_1($stringUtil.toString_1($this.motionGesture))
        $stringBuffer.append_1($this.commonLabels.CURRENT)
        $stringBuffer.append_1($stringUtil.toString_1($this.currentPoint))
        $stringBuffer.append_1([MotionGestureEvent]::PREVIOUS)
        $stringBuffer.append_1($stringUtil.toString_1($this.previousPoint))
        $stringBuffer.append_1([MotionGestureEvent]::HASHCODE)
        $stringBuffer.appendint_1([TsUtil]::getInstance_0().hashCode_1($this))
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getId_0() {
        return $this.id
        return $null
    }
}


