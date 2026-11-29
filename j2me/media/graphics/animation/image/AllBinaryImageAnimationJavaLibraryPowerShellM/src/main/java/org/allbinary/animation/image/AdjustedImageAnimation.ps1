# Generated Code Do Not Modify
# package org.allbinary.animation.image

class AdjustedImageAnimation : ImageAnimation {
    [object] $dx = 0
    [object] $dy = 0

    [void] initFields_AdjustedImageAnimation() {
    }
    [object] jinit_AdjustedImageAnimation_4($image_l, $dx_l, $dy_l, $animationBehavior) {
        $this.jinit_ImageAnimation_2($image_l, $animationBehavior)
        $this.initFields_AdjustedImageAnimation()
        $this.init_2($dx_l, $dy_l)
        return $this
    }
    [void] init_2($dx_l, $dy_l) {
        $this.setDx_1($dx_l)
        $this.setDy_1($dy_l)
    }
    [void] paintXY_3($graphics, $x, $y) {
        ([ImageAnimation]$this).paintXY_3($graphics, [JR]::i32($x + $this.dx), [JR]::i32($y + $this.dy))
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


