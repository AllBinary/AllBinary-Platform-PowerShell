# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion

class MotionRectanglesResultsEvent : AllBinaryEventObject {
    [object] $frame = $null
    [object] $motionRectangles = $null

    [void] initFields_MotionRectanglesResultsEvent() {
    }
    [object] jinit_MotionRectanglesResultsEvent_3($anyType, $frame_l, $motionRectangles_l) {
        $this.jinit_AllBinaryEventObject_1($anyType)
        $this.initFields_MotionRectanglesResultsEvent()
        $this.frame = $frame_l
        $this.setMotionRectangles_1($motionRectangles_l)
        return $this
    }
    [object] getMotionRectangles_0() {
        return $this.motionRectangles
        return $null
    }
    [void] setMotionRectangles_1($motionRectangles_l) {
        $this.motionRectangles = $motionRectangles_l
    }
    [object] getFrame_0() {
        return $this.frame
        return $null
    }
}


