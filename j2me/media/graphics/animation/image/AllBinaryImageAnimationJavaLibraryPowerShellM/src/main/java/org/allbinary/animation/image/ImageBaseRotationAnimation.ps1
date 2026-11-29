# Generated Code Do Not Modify
# package org.allbinary.animation.image

class ImageBaseRotationAnimation : RotationAnimation {
    [object] $image = $null
    [object] $anchor = 0

    [void] initFields_ImageBaseRotationAnimation() {
        $this.anchor = [Anchor]::TOP_LEFT
    }
    [object] jinit_ImageBaseRotationAnimation_4($image_l, $angleInfo_l, $totalAngle, $animationBehavior) {
        $this.jinit_RotationAnimation_3($angleInfo_l, [CircularIndexUtil]::createInstance_1([JR]::idiv($totalAngle, $angleInfo_l.getAngleIncrementInfo_0().getAngleIncrement_0())), $animationBehavior)
        $this.initFields_ImageBaseRotationAnimation()
        $this.image = $image_l
        return $this
    }
    [object] getAnimationSize_0() {
        return $this.getSize_0()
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
    [object] getWidth_0() {
        return $this.image.getWidth_0()
        return $null
    }
    [object] getHeight_0() {
        return $this.image.getHeight_0()
        return $null
    }
    [void] close_0() {
        [DisposalUtil]::getInstance_0().disposeImage_1($this.image)
    }
    [void] finalize_0() {
        [DisposalUtil]::getInstance_0().disposeImage_1($this.image)
    }
}


