# Generated Code Do Not Modify
# package org.allbinary.animation.image

class TweenedImageAnimation : IndexedAnimation {
    [object] $image = $null
    [object] $dx = 0
    [object] $dy = 0
    [object] $totalFrames = 0
    [object] $circularIndexUtil = $null
    [object] $anchor = 0

    [void] initFields_TweenedImageAnimation() {
        $this.anchor = [Anchor]::TOP_LEFT
    }
    [object] jinit_TweenedImageAnimation_5($image_l, $dx_l, $dy_l, $totalFrames_l, $animationBehavior) {
        $this.jinit_IndexedAnimation_1($animationBehavior)
        $this.initFields_TweenedImageAnimation()
        $this.image = $image_l
        $this.dx = $dx_l
        $this.dy = $dy_l
        $this.totalFrames = $totalFrames_l
        $this.circularIndexUtil = [CircularIndexUtil]::createInstance_1($this.totalFrames)
        return $this
    }
    [object] getAnimationSize_0() {
        return $this.getSize_0()
        return $null
    }
    [void] nextFrame_0() {
        $this.circularIndexUtil.next_0()
    }
    [void] previousFrame_0() {
        $this.circularIndexUtil.previous_0()
    }
    [void] setFrame_1($index) {
        $this.circularIndexUtil.setIndex_1($index)
    }
    [object] getFrame_0() {
        return $this.circularIndexUtil.getIndex_0()
        return $null
    }
    [object] getSize_0() {
        return $this.totalFrames
        return $null
    }
    [void] setSequence_1($sequence) {
    }
    [object] getSequence_0() {
        return [PrimitiveIntUtil]::getArrayInstance_0()
        return $null
    }
    [void] paintXY_3($graphics, $x, $y) {
        $frame = $this.getFrame_0()
        $currentX = [JR]::imul($this.dx, $frame)
        $currentY = [JR]::imul($this.dy, $frame)
        $graphics.drawImage_4($this.image, [JR]::i32($x + $currentX), [JR]::i32($y + $currentY), $this.anchor)
    }
    [void] close_0() {
        [DisposalUtil]::getInstance_0().disposeImage_1($this.image)
    }
    [void] finalize_0() {
        [DisposalUtil]::getInstance_0().disposeImage_1($this.image)
    }
}


