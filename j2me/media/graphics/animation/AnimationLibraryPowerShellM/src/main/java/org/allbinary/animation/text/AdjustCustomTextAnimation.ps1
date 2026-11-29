# Generated Code Do Not Modify
# package org.allbinary.animation.text

class AdjustCustomTextAnimation : CustomTextAnimation {
    [object] $dx = 0
    [object] $dy = 0

    [void] initFields_AdjustCustomTextAnimation() {
    }
    [object] jinit_AdjustCustomTextAnimation_5($text, $fontSize_l, $dx_l, $dy_l, $animationBehavior) {
        $this.jinit_CustomTextAnimation_3($text, $fontSize_l, $animationBehavior)
        $this.initFields_AdjustCustomTextAnimation()
        $this.dx = $dx_l
        $this.dy = $dy_l
        return $this
    }
    [object] getDx_0() {
        return $this.dx
        return $null
    }
    [void] setDx_1($dx_l) {
        $this.dx = $dx_l
    }
    [object] getDy_0() {
        return $this.dy
        return $null
    }
    [void] setDy_1($dy_l) {
        $this.dy = $dy_l
    }
    [void] paintXY_3($graphics, $x, $y) {
        ([CustomTextAnimation]$this).paintXY_3($graphics, [JR]::i32($x + $this.dx), [JR]::i32($y + $this.dy))
    }
}


