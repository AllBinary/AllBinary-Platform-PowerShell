# Generated Code Do Not Modify
# package org.allbinary.animation.image

class AdjustedImageArrayRotationAnimation : ImageArrayRotationAnimation {
    [object] $dx = 0
    [object] $dy = 0

    [void] initFields_AdjustedImageArrayRotationAnimation() {
    }
    static [object] createAdjustedImageArrayRotationAnimationInfo_2($anyType, $animationBehavior) {
        $imageRotationAnimationInfo = $anyType
        return [AdjustedImageArrayRotationAnimation]::new().jinit_AdjustedImageArrayRotationAnimation_6($imageRotationAnimationInfo.getImageArray_0(), $imageRotationAnimationInfo.getAngleInfoP_0(), $imageRotationAnimationInfo.getTotalAngle_0(), $imageRotationAnimationInfo.getDx_0(), $imageRotationAnimationInfo.getDy_0(), $animationBehavior)
        return $null
    }
    static [object] createAnimation_4($imageArray_l, $angleInfo_l, $totalAngle, $animationBehavior) {
        return [AdjustedImageArrayRotationAnimation]::new().jinit_AdjustedImageArrayRotationAnimation_6($imageArray_l, $angleInfo_l, $totalAngle, [JR]::i32(-(([int]$imageArray_l[0].getWidth_0() -shr 2))), [JR]::i32(-(([int]$imageArray_l[0].getHeight_0() -shr 2))), $animationBehavior)
        return $null
    }
    [object] jinit_AdjustedImageArrayRotationAnimation_6($imageArray_l, $angleInfo_l, $totalAngle, $dx_l, $dy_l, $animationBehavior) {
        $this.jinit_ImageArrayRotationAnimation_4($imageArray_l, $angleInfo_l, $totalAngle, $animationBehavior)
        $this.initFields_AdjustedImageArrayRotationAnimation()
        $this.init_2($dx_l, $dy_l)
        return $this
    }
    [void] init_2($dx_l, $dy_l) {
        $this.setDx_1($dx_l)
        $this.setDy_1($dy_l)
    }
    [void] paintXY_3($graphics, $x, $y) {
        ([ImageArrayRotationAnimation]$this).paintXY_3($graphics, [JR]::i32($x + $this.dx), [JR]::i32($y + $this.dy))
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


