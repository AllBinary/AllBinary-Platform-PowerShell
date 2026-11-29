# Generated Code Do Not Modify
# package org.allbinary.animation.image

class AllBinaryAdjustedJ2SEImageRotationAnimation : AllBinaryJ2SEImageRotationAnimation {
    [object] $dx = 0
    [object] $dy = 0

    [void] initFields_AllBinaryAdjustedJ2SEImageRotationAnimation() {
    }
    [object] jinit_AllBinaryAdjustedJ2SEImageRotationAnimation_7($originalImage, $image_l, $angleInfo_l, $totalAngle, $dx_l, $dy_l, $animationBehavior) {
        $this.jinit_AllBinaryJ2SEImageRotationAnimation_5($originalImage, $image_l, $angleInfo_l, $totalAngle, $animationBehavior)
        $this.initFields_AllBinaryAdjustedJ2SEImageRotationAnimation()
        $this.init_2($dx_l, $dy_l)
        return $this
    }
    [void] init_2($dx_l, $dy_l) {
        $this.dx = $dx_l
        $this.dy = $dy_l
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
    [void] paintXY_3($graphics, $x, $y) {
        ([AllBinaryJ2SEImageRotationAnimation]$this).paintXY_3($graphics, [JR]::i32($x + $this.dx), [JR]::i32($y + $this.dy))
    }
}


