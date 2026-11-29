# Generated Code Do Not Modify
# package org.allbinary.animation.image

class AdjustedLeftToRightImageAnimation : LeftToRightImageAnimation {
    [object] $dx = 0
    [object] $dy = 0

    [void] initFields_AdjustedLeftToRightImageAnimation() {
    }
    [object] jinit_AdjustedLeftToRightImageAnimation_5($image_l, $sequenceArray_l, $dx_l, $dy_l, $animationBehavior) {
        $this.jinit_LeftToRightImageAnimation_3($image_l, $sequenceArray_l, $animationBehavior)
        $this.initFields_AdjustedLeftToRightImageAnimation()
        $this.init_2($dx_l, $dy_l)
        return $this
    }
    [void] init_2($dx_l, $dy_l) {
        $this.dx = $dx_l
        $this.dy = $dy_l
    }
    [void] paintXY_3($graphics, $x, $y) {
        ([LeftToRightImageAnimation]$this).paintXY_3($graphics, [JR]::i32($x + $this.dx), [JR]::i32($y + $this.dy))
    }
}


