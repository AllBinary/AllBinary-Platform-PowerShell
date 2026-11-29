# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion

class MotionRectanglesResultsFrameCacheable : JObject {
    static [string] $jinterfaces = ' CacheableInterface '
    [object] $motionRectangles = $null
    [object] $frame = $null

    [void] initFields_MotionRectanglesResultsFrameCacheable() {
    }
    [object] jinit_MotionRectanglesResultsFrameCacheable_2($motionRectangles_l, $frame_l) {
        $this.jinit_JObject_0()
        $this.initFields_MotionRectanglesResultsFrameCacheable()
        $this.frame = $frame_l
        $this.setMotionRectangles_1($motionRectangles_l)
        return $this
    }
    [object] getKey_0() {
        return $this.frame
        return $null
    }
    [object] getMotionRectangles_0() {
        return $this.motionRectangles
        return $null
    }
    [void] setMotionRectangles_1($motionRectangles_l) {
        $this.motionRectangles = $motionRectangles_l
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([JR]::getClass($this).getName_0())
        $stringBuffer.append_1(' Frame: ')
        $stringBuffer.append_1($this.getKey_0().toString_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


