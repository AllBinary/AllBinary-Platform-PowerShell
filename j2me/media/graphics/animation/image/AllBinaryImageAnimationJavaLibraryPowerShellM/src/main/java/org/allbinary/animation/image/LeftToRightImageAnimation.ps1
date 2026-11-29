# Generated Code Do Not Modify
# package org.allbinary.animation.image

class LeftToRightImageAnimation : ImageSegmentAnimation {
    [object] $currentWidth = 0
    [object] $anchor = 0

    [void] initFields_LeftToRightImageAnimation() {
        $this.anchor = [Anchor]::TOP_LEFT
    }
    [object] jinit_LeftToRightImageAnimation_3($image_l, $sequenceArray_l, $animationBehavior) {
        $this.jinit_ImageSegmentAnimation_3($image_l, $sequenceArray_l, $animationBehavior)
        $this.initFields_LeftToRightImageAnimation()
        $this.currentWidth = 0
        if (([JR]::eq($this.getSequence_0()[0], [JR]::i32(-1)))) {
            $this.setFrame_1([JR]::i32($this.getSize_0() - 1))
        }
        return $this
    }
    [void] nextFrame_0() {
        if (([JR]::eq($this.getSequence_0()[0], [JR]::i32(-1)))) {
            ([ImageSegmentAnimation]$this).previousFrame_0()
        } else {
            ([ImageSegmentAnimation]$this).nextFrame_0()
        }
        $this.update_0()
    }
    [void] previousFrame_0() {
        if (([JR]::eq($this.getSequence_0()[0], [JR]::i32(-1)))) {
            ([ImageSegmentAnimation]$this).nextFrame_0()
        } else {
            ([ImageSegmentAnimation]$this).previousFrame_0()
        }
        $this.update_0()
    }
    [void] setFrame_1($index) {
        ([ImageSegmentAnimation]$this).setFrame_1($index)
        $this.update_0()
    }
    [void] update_0() {
        $this.currentWidth = [JR]::idiv([JR]::imul($this.getDrawWidth_0(), $this.getFrame_0()), $this.getSize_0())
    }
    [void] paintXY_3($graphics, $x, $y) {
        $graphics.drawRegion_9($this.getImage_0(), $this.getStartX_0(), $this.getStartY_0(), $this.currentWidth, $this.getDrawHeight_0(), [Sprite]::TRANS_NONE, $x, $y, $this.anchor)
    }
}


