# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion

class MotionRectangle : JObject {
    static [string] $jinterfaces = ' Cloneable '
    [object] $rectangle = $null
    [object] $pixelDeltaVector = $null

    [void] initFields_MotionRectangle() {
    }
    [object] jinit_MotionRectangle_1($rectangle_l) {
        $this.jinit_JObject_0()
        $this.initFields_MotionRectangle()
        $this.setRectangle_1($rectangle_l)
        $this.setPixelDeltaVector_1([BasicArrayListD]::new().jinit_BasicArrayListD_0())
        return $this
    }
    [object] getRectangle_0() {
        return $this.rectangle
        return $null
    }
    [void] setRectangle_1($rectangle_l) {
        $this.rectangle = $rectangle_l
    }
    [object] getPixelDeltaVector_0() {
        return $this.pixelDeltaVector
        return $null
    }
    [void] setPixelDeltaVector_1($pixelDeltaVector_l) {
        $this.pixelDeltaVector = $pixelDeltaVector_l
    }
    [object] clone_0() {
        $motionRectangle = [MotionRectangle]::new().jinit_MotionRectangle_1($this.getRectangle_0().clone_0())
        $motionRectangle.setPixelDeltaVector_1($this.getPixelDeltaVector_0().clone_0())
        return $motionRectangle
        return $null
    }
}


