# Generated Code Do Not Modify
# package org.allbinary.animation.image

class RightToLeftImageAnimation : ImageSegmentAnimation {
    [object] $startWidth = 0
    [object] $currentWidth = 0
    [object] $anchor = 0

    [void] initFields_RightToLeftImageAnimation() {
        $this.anchor = [Anchor]::TOP_LEFT
    }
    [object] jinit_RightToLeftImageAnimation_2($image_l, $animationBehavior) {
        $this.jinit_ImageSegmentAnimation_3($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), $animationBehavior)
        $this.initFields_RightToLeftImageAnimation()
        $this.setFrame_1([JR]::i32($this.getSize_0() - 1))
        return $this
    }
    [void] nextFrame_0() {
        ([ImageSegmentAnimation]$this).previousFrame_0()
        $this.update_0()
    }
    [void] previousFrame_0() {
        ([ImageSegmentAnimation]$this).nextFrame_0()
        $this.update_0()
    }
    [void] setFrame_1($index) {
        ([ImageSegmentAnimation]$this).setFrame_1($index)
        $this.update_0()
    }
    [void] update_0() {
        $this.startWidth = [JR]::idiv([JR]::imul($this.getDrawWidth_0(), $this.getFrame_0()), $this.getSize_0())
        $this.currentWidth = [JR]::i32($this.getDrawWidth_0() - $this.startWidth)
    }
    [void] paintXY_3($graphics, $x, $y) {
        $graphics.drawRegion_9($this.getImage_0(), $this.startWidth, $this.getStartY_0(), $this.currentWidth, $this.getDrawHeight_0(), [Sprite]::TRANS_NONE, [JR]::i32($x + $this.startWidth), $y, $this.anchor)
    }
}


