# Generated Code Do Not Modify
# package org.allbinary.animation

class AdjustedVectorAnimation : VectorAnimation {
    [object] $dx = 0
    [object] $dy = 0

    [void] initFields_AdjustedVectorAnimation() {
    }
    [object] jinit_AdjustedVectorAnimation_5($currentPoints_l, $basicColor_l, $dx_l, $dy_l, $animationBehavior) {
        $this.jinit_VectorAnimation_3($currentPoints_l, $basicColor_l, $animationBehavior)
        $this.initFields_AdjustedVectorAnimation()
        $this.dx = $dx_l
        $this.dy = $dy_l
        return $this
    }
    [void] paintXY_3($graphics, $x, $y) {
        ([VectorAnimation]$this).paintXY_3($graphics, [JR]::i32($x + $this.dx), [JR]::i32($y + $this.dy))
    }
}


