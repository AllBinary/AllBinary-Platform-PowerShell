# Generated Code Do Not Modify
# package org.allbinary.animation.image

class TopToBottomImageAnimation : ImageSegmentAnimation {
    [object] $currentHeight = 0
    [object] $anchor = 0

    [void] initFields_TopToBottomImageAnimation() {
        $this.anchor = [Anchor]::TOP_LEFT
    }
    [object] jinit_TopToBottomImageAnimation_3($image_l, $sequenceArray_l, $animationBehavior) {
        $this.jinit_ImageSegmentAnimation_3($image_l, $sequenceArray_l, $animationBehavior)
        $this.initFields_TopToBottomImageAnimation()
        $this.currentHeight = 0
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
        $this.currentHeight = [JR]::idiv([JR]::imul($this.getDrawHeight_0(), $this.getFrame_0()), $this.getSize_0())
    }
    [void] paintXY_3($graphics, $x, $y) {
        $graphics.drawRegion_9($this.getImage_0(), $this.getStartX_0(), $this.getStartY_0(), $this.getDrawWidth_0(), $this.currentHeight, [Sprite]::TRANS_NONE, $x, $y, $this.anchor)
    }
}


