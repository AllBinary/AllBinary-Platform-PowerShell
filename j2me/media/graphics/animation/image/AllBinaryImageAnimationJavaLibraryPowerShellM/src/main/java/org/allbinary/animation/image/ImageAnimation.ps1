# Generated Code Do Not Modify
# package org.allbinary.animation.image

class ImageAnimation : IndexedAnimation {
    [object] $image = $null
    [object] $anchor = 0

    [void] initFields_ImageAnimation() {
        $this.anchor = [Anchor]::TOP_LEFT
    }
    [object] jinit_ImageAnimation_2($image_l, $animationBehavior) {
        $this.jinit_IndexedAnimation_1($animationBehavior)
        $this.initFields_ImageAnimation()
        $this.image = $image_l
        return $this
    }
    [object] getAnimationSize_0() {
        return $this.getSize_0()
        return $null
    }
    [void] nextFrame_0() {
    }
    [void] previousFrame_0() {
    }
    [void] setFrame_1($index) {
    }
    [object] getFrame_0() {
        return 0
        return $null
    }
    [object] getSize_0() {
        return 1
        return $null
    }
    [void] setSequence_1($sequence) {
    }
    [object] getSequence_0() {
        return [PrimitiveIntUtil]::getArrayInstance_0()
        return $null
    }
    [void] paintXY_3($graphics, $x, $y) {
        $graphics.drawImage_4($this.image, $x, $y, $this.anchor)
    }
    [object] getImage_0() {
        return $this.image
        return $null
    }
    [void] close_0() {
        [DisposalUtil]::getInstance_0().disposeImage_1($this.image)
    }
    [void] finalize_0() {
        [DisposalUtil]::getInstance_0().disposeImage_1($this.image)
    }
}


