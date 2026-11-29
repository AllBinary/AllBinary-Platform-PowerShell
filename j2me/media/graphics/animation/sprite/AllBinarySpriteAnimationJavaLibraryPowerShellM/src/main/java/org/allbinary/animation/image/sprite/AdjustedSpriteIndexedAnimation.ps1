# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite

class AdjustedSpriteIndexedAnimation : SpriteIndexedAnimation {
    [object] $dx = 0
    [object] $dy = 0

    [void] initFields_AdjustedSpriteIndexedAnimation() {
    }
    [object] jinit_AdjustedSpriteIndexedAnimation_6($sprite_l, $image_l, $basicColorArray_l, $dx_l, $dy_l, $animationBehavior) {
        $this.jinit_SpriteIndexedAnimation_4($sprite_l, $image_l, $basicColorArray_l, $animationBehavior)
        $this.initFields_AdjustedSpriteIndexedAnimation()
        $this.dx = $dx_l
        $this.dy = $dy_l
        return $this
    }
    [void] paintFrame_4($graphics, $frame, $x, $y) {
        $this.setFrame_1($frame)
        $this.sprite.setPosition_2([JR]::i32($x + $this.dx), [JR]::i32($y + $this.dy))
        ([SpriteIndexedAnimation]$this).paint_1($graphics)
    }
    [void] paintXY_3($g, $x, $y) {
        $this.sprite.setPosition_2([JR]::i32($x + $this.dx), [JR]::i32($y + $this.dy))
        ([SpriteIndexedAnimation]$this).paint_1($g)
    }
    [void] paint_1($g) {
        $this.sprite.setPosition_2($this.dx, $this.dy)
        ([SpriteIndexedAnimation]$this).paint_1($g)
    }
}


