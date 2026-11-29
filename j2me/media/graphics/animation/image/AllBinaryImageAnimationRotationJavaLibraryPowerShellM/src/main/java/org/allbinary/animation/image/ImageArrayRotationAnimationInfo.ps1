# Generated Code Do Not Modify
# package org.allbinary.animation.image

class ImageArrayRotationAnimationInfo : JObject {
    [object] $imageArray = $null
    [object] $angleIncrement = 0
    [object] $totalAngle = 0
    [object] $dx = 0
    [object] $dy = 0

    [void] initFields_ImageArrayRotationAnimationInfo() {
    }
    [object] jinit_ImageArrayRotationAnimationInfo_5($imageArray_l, $angleIncrement_l, $totalAngle_l, $dx_l, $dy_l) {
        $this.jinit_JObject_0()
        $this.initFields_ImageArrayRotationAnimationInfo()
        $this.imageArray = $imageArray_l
        $this.angleIncrement = $angleIncrement_l
        $this.totalAngle = $totalAngle_l
        $this.dx = $dx_l
        $this.dy = $dy_l
        return $this
    }
    [void] setImageArray_1($imageArray_l) {
        $this.imageArray = $imageArray_l
    }
    [object] getImageArray_0() {
        return $this.imageArray
        return $null
    }
    [object] getAngleInfoP_0() {
        return [AngleInfo]::getInstance_1([JR]::i16($this.angleIncrement))
        return $null
    }
    [void] setTotalAngle_1($totalAngle_l) {
        $this.totalAngle = $totalAngle_l
    }
    [object] getTotalAngle_0() {
        return $this.totalAngle
        return $null
    }
    [void] setDx_1($dx_l) {
        $this.dx = $dx_l
    }
    [object] getDx_0() {
        return $this.dx
        return $null
    }
    [void] setDy_1($dy_l) {
        $this.dy = $dy_l
    }
    [object] getDy_0() {
        return $this.dy
        return $null
    }
}


