# Generated Code Do Not Modify
# package org.allbinary.animation.image

class AdjustedImageBaseRotationAnimation : ImageBaseRotationAnimation {
    [object] $dx = 0
    [object] $dy = 0

    [void] initFields_AdjustedImageBaseRotationAnimation() {
    }
    [object] jinit_AdjustedImageBaseRotationAnimation_6($image_l, $angleInfo_l, $totalAngle, $dx_l, $dy_l, $animationBehavior) {
        $this.jinit_ImageBaseRotationAnimation_4($image_l, $angleInfo_l, $totalAngle, $animationBehavior)
        $this.initFields_AdjustedImageBaseRotationAnimation()
        $this.init_2($dx_l, $dy_l)
        return $this
    }
    [void] init_2($dx_l, $dy_l) {
        $this.dx = $dx_l
        $this.dy = $dy_l
    }
    [void] paintXY_3($graphics, $x, $y) {
        ([ImageBaseRotationAnimation]$this).paintXY_3($graphics, [JR]::i32($x + $this.dx), [JR]::i32($y + $this.dy))
    }
}


