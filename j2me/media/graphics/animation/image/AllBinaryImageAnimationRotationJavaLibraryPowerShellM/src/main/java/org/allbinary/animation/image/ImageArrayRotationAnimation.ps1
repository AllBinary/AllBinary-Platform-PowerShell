# Generated Code Do Not Modify
# package org.allbinary.animation.image

class ImageArrayRotationAnimation : ImageArrayBaseRotationAnimation {
    [object] $expectedTotalFrames = 0

    [void] initFields_ImageArrayRotationAnimation() {
    }
    static [object] createAnimation_2($anyType, $animationBehavior) {
        $imageRotationAnimationInfo = $anyType
        return [ImageArrayRotationAnimation]::new().jinit_ImageArrayRotationAnimation_4($imageRotationAnimationInfo.getImageArray_0(), $imageRotationAnimationInfo.getAngleInfoP_0(), $imageRotationAnimationInfo.getTotalAngle_0(), $animationBehavior)
        return $null
    }
    [object] jinit_ImageArrayRotationAnimation_4($imageArray_l, $angleInfo_l, $totalAngle, $animationBehavior) {
        $this.jinit_ImageArrayBaseRotationAnimation_3($imageArray_l, $angleInfo_l, $animationBehavior)
        $this.initFields_ImageArrayRotationAnimation()
        $this.initImageArray_3($imageArray_l, $angleInfo_l, $totalAngle)
        return $this
    }
    [void] initImageArray_3($imageArray_l, $angleInfo_l, $totalAngle) {
        $this.expectedTotalFrames = [JR]::idiv($totalAngle, $this.angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())
        $this.angleInfo.adjustAngle_1(0)
        if (($this.expectedTotalFrames -ne $this.getSize_0())) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Wrong Number of Frames'))
        }
    }
    [void] setImageArray_1($imageArray_l) {
        ([ImageArrayBaseRotationAnimation]$this).setImageArray_1($imageArray_l)
        $this.angleInfo.adjustAngle_1(0)
    }
}


