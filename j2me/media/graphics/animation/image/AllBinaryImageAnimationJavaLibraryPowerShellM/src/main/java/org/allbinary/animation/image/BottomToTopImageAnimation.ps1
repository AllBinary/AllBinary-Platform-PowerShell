# Generated Code Do Not Modify
# package org.allbinary.animation.image

class BottomToTopImageAnimation : ImageSegmentAnimation {
    [object] $startHeight = 0
    [object] $currentHeight = 0
    [object] $anchor = 0

    [void] initFields_BottomToTopImageAnimation() {
        $this.anchor = [Anchor]::TOP_LEFT
    }
    [object] jinit_BottomToTopImageAnimation_2($image_l, $animationBehavior) {
        $this.jinit_ImageSegmentAnimation_3($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), $animationBehavior)
        $this.initFields_BottomToTopImageAnimation()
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
        $this.startHeight = [JR]::idiv([JR]::imul($this.getDrawHeight_0(), $this.getFrame_0()), $this.getSize_0())
        $this.currentHeight = [JR]::i32($this.getDrawHeight_0() - $this.startHeight)
    }
    [void] paintXY_3($graphics, $x, $y) {
        $graphics.drawRegion_9($this.getImage_0(), $this.getStartX_0(), $this.startHeight, $this.getDrawWidth_0(), $this.currentHeight, [Sprite]::TRANS_NONE, $x, [JR]::i32($y + $this.startHeight), $this.anchor)
    }
}


