# Generated Code Do Not Modify
# package org.allbinary.animation.caption

class CaptionAnimation : Animation {
    [object] $animationInterface = $null
    [object] $overlayAnimationInterface = $null
    [object] $captionDx = 0
    [object] $captionDy = 0
    [object] $dx = 0
    [object] $dy = 0

    [void] initFields_CaptionAnimation() {
    }
    [object] jinit_CaptionAnimation_6($animationInterface_l, $overlayAnimationInterface_l, $captionDx_l, $captionDy_l, $dx_l, $dy_l) {
        $this.jinit_Animation_0()
        $this.initFields_CaptionAnimation()
        $this.animationInterface = $animationInterface_l
        $this.overlayAnimationInterface = $overlayAnimationInterface_l
        $this.captionDx = $captionDx_l
        $this.captionDy = $captionDy_l
        $this.dx = $dx_l
        $this.dy = $dy_l
        return $this
    }
    [void] nextFrame_0() {
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.animationInterface.paintXY_3($graphics, [JR]::i32($x + $this.captionDx), [JR]::i32($y + $this.captionDy))
        $this.overlayAnimationInterface.paintXY_3($graphics, [JR]::i32([JR]::i32($x + $this.captionDx) + $this.dx), [JR]::i32([JR]::i32($y + $this.captionDy) + $this.dy))
    }
    [void] paintThreedXYZ_4($graphics, $x, $y, $z) {
        $this.animationInterface.paintThreedXYZ_4($graphics, [JR]::i32($x + $this.captionDx), [JR]::i32($y + $this.captionDy), $z)
        $this.overlayAnimationInterface.paintThreedXYZ_4($graphics, [JR]::i32([JR]::i32($x + $this.captionDx) + $this.dx), [JR]::i32([JR]::i32($y + $this.captionDy) + $this.dy), $z)
    }
}


