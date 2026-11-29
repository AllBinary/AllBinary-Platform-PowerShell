# Generated Code Do Not Modify
# package org.allbinary.animation.image

class AdjustedRightToLeftImageAnimation : RightToLeftImageAnimation {
    [object] $dx = 0
    [object] $dy = 0

    [void] initFields_AdjustedRightToLeftImageAnimation() {
    }
    [object] jinit_AdjustedRightToLeftImageAnimation_4($image_l, $dx_l, $dy_l, $animationBehavior) {
        $this.jinit_RightToLeftImageAnimation_2($image_l, $animationBehavior)
        $this.initFields_AdjustedRightToLeftImageAnimation()
        $this.init_2($dx_l, $dy_l)
        return $this
    }
    [void] init_2($dx_l, $dy_l) {
        $this.dx = $dx_l
        $this.dy = $dy_l
    }
    [void] paintXY_3($graphics, $x, $y) {
        ([RightToLeftImageAnimation]$this).paintXY_3($graphics, [JR]::i32($x + $this.dx), [JR]::i32($y + $this.dy))
    }
}


