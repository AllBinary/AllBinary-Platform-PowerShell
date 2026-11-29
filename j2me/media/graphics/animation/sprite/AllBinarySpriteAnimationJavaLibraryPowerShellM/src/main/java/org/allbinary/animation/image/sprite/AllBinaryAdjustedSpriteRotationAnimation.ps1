# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite

class AllBinaryAdjustedSpriteRotationAnimation : AllBinarySpriteRotationAnimation {
    [object] $dx = 0
    [object] $dy = 0

    [void] initFields_AllBinaryAdjustedSpriteRotationAnimation() {
    }
    [object] jinit_AllBinaryAdjustedSpriteRotationAnimation_5($sprite_l, $image_l, $dx_l, $dy_l, $animationBehavior) {
        $this.jinit_AllBinarySpriteRotationAnimation_3($sprite_l, $image_l, $animationBehavior)
        $this.initFields_AllBinaryAdjustedSpriteRotationAnimation()
        $this.dx = $dx_l
        $this.dy = $dy_l
        return $this
    }
    [void] paintXY_3($g, $x, $y) {
        $this.sprite.setPosition_2([JR]::i32($x + $this.dx), [JR]::i32($y + $this.dy))
        $this.paint_1($g)
    }
}


