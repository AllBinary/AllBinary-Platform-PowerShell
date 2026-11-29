# Generated Code Do Not Modify
# package org.allbinary.animation.image

class ImageArrayBaseRotationAnimation : RotationAnimation {
    [object] $imageModifierUtil = $null
    [object] $originalImageArray = $null
    [object] $imageArray = $null
    [object] $currentImage = $null
    [object] $totalFrames = 0
    [object] $anchor = 0

    [void] initFields_ImageArrayBaseRotationAnimation() {
        $this.imageModifierUtil = [ImageModifierUtil]::getInstanceOrCreate_0()
        $this.imageArray = [NullImage]::NULL_IMAGE_ARRAY
        $this.anchor = [Anchor]::TOP_LEFT
    }
    [object] jinit_ImageArrayBaseRotationAnimation_3($originalImageArray_l, $angleInfo_l, $animationBehavior) {
        $this.jinit_RotationAnimation_3($angleInfo_l, [CircularIndexUtil]::createInstance_1([JR]::idiv(360, $angleInfo_l.getAngleIncrementInfo_0().getAngleIncrement_0())), $animationBehavior)
        $this.initFields_ImageArrayBaseRotationAnimation()
        $this.originalImageArray = $originalImageArray_l
        $this.setImageArray_1($this.imageModifierUtil.getImageArray_1($originalImageArray_l))
        $this.currentImage = $this.imageArray[$this.circularIndexUtil.getIndex_0()]
        return $this
    }
    [object] getAnimationSize_0() {
        return $this.getSize_0()
        return $null
    }
    [void] setAlpha_1($alpha) {
        if ((-not [JR]::eq($this.alphaP, $alpha))) {
            ([RotationAnimation]$this).setAlpha_1($alpha)
            $this.imageModifierUtil.reset_0()
            $index = $this.circularIndexUtil.getIndex_0()
            $this.imageModifierUtil.setAlpha_4($this.originalImageArray[$index], $this.imageArray[$index], $index, $this.alphaP)
        }
    }
    [void] nextRotation_0() {
        ([RotationAnimation]$this).nextRotation_0()
        $index = $this.circularIndexUtil.getIndex_0()
        $this.imageModifierUtil.setAlpha_4($this.originalImageArray[$index], $this.imageArray[$index], $index, $this.alphaP)
        $this.currentImage = $this.imageArray[$index]
    }
    [void] previousRotation_0() {
        ([RotationAnimation]$this).previousRotation_0()
        $index = $this.circularIndexUtil.getIndex_0()
        $this.imageModifierUtil.setAlpha_4($this.originalImageArray[$index], $this.imageArray[$index], $index, $this.alphaP)
        $this.currentImage = $this.imageArray[$index]
    }
    [void] setFrame_1($index2) {
        ([RotationAnimation]$this).setFrame_1($index2)
        $index = $this.circularIndexUtil.getIndex_0()
        $this.imageModifierUtil.setAlpha_4($this.originalImageArray[$index], $this.imageArray[$index], $index, $this.alphaP)
        $this.currentImage = $this.imageArray[$index]
    }
    [void] setSequence_1($sequence) {
    }
    [object] getSequence_0() {
        return [PrimitiveIntUtil]::getArrayInstance_0()
        return $null
    }
    [void] setImageArray_1($imageArray_l) {
        $this.imageArray = $imageArray_l
        $this.totalFrames = $imageArray_l.Length
        $this.circularIndexUtil = [CircularIndexUtil]::createInstance_1($this.totalFrames)
    }
    [void] paintXY_3($graphics, $x, $y) {
        $graphics.drawImage_4($this.currentImage, $x, $y, $this.anchor)
    }
    [void] close_0() {
        $disposalUtil = [DisposalUtil]::getInstance_0()
        $size2 = $this.imageArray.Length
        $index = 0
        for (; ($index -lt $size2); $index++) {
            $disposalUtil.disposeImage_1($this.imageArray[$index])
        }
        $size = $this.originalImageArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $disposalUtil.disposeImage_1($this.originalImageArray[$index])
        }
        $disposalUtil.disposeImage_1($this.currentImage)
    }
    [void] finalize_0() {
        $disposalUtil = [DisposalUtil]::getInstance_0()
        $size2 = $this.imageArray.Length
        $index = 0
        for (; ($index -lt $size2); $index++) {
            $disposalUtil.disposeImage_1($this.imageArray[$index])
        }
        $size = $this.originalImageArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $disposalUtil.disposeImage_1($this.originalImageArray[$index])
        }
        $disposalUtil.disposeImage_1($this.currentImage)
    }
}


