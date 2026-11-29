# Generated Code Do Not Modify
# package org.allbinary.animation.image

class AllBinaryJ2SEImageRotationAnimation : ImageBaseRotationAnimation {
    [object] $imageRotationUtil = $null
    [object] $imageModifierUtil = $null
    [object] $realOriginalImage = $null
    [object] $originalImageArray = $null
    [object] $twoImages = $null
    [object] $imageToShow = $null
    [object] $bufferedImageIndex = 0
    [object] $lastScaleX = 0.0
    [object] $lastScaleY = 0.0
    [object] $scaleX = 0.0
    [object] $scaleY = 0.0
    [object] $maxScaleX = 0.0
    [object] $maxScaleY = 0.0
    [object] $alphaProcessor = $null
    [object] $setColorProcessor = $null
    [object] $changeColorProcessor = $null
    [object] $scaleProcessor = $null

    [void] initFields_AllBinaryJ2SEImageRotationAnimation() {
        $this.imageRotationUtil = [ImageRotationUtil]::getInstance_0()
        $this.imageModifierUtil = [ImageModifierUtil]::getInstanceOrCreate_0()
        $this.originalImageArray = [object[]]::new(1)
        $this.twoImages = [object[]]::new(2)
        $this.lastScaleX = [JR]::f32(1.0)
        $this.lastScaleY = [JR]::f32(1.0)
        $this.scaleX = [JR]::f32(1.0)
        $this.scaleY = [JR]::f32(1.0)
        $this.alphaProcessor = [ModifierBaseProcessor]::getInstance_0()
        $this.setColorProcessor = [ModifierBaseProcessor]::getInstance_0()
        $this.changeColorProcessor = [ModifierBaseProcessor]::getInstance_0()
        $this.scaleProcessor = [ScaleProcessor]::getInstance_0()
    }
    [object] jinit_AllBinaryJ2SEImageRotationAnimation_5($originalImage, $image_l, $angleInfo_l, $totalAngle, $animationBehavior) {
        $this.jinit_ImageBaseRotationAnimation_4($image_l, $angleInfo_l, $totalAngle, $animationBehavior)
        $this.initFields_AllBinaryJ2SEImageRotationAnimation()
        $this.realOriginalImage = $originalImage
        $this.originalImageArray[0] = $originalImage
        $this.imageToShow = $image_l
        $this.twoImages[0] = $image_l
        $this.twoImages[1] = [ImageCopyUtil]::getInstance_0().createImageForRotation_1($image_l)
        return $this
    }
    [void] setBasicColorP_1($basicColor_l) {
        $changed = $false
        if ((([JR]::isNull($this.getBasicColorP_0())) -or ($this.getBasicColorP_0().intValue_0() -ne $basicColor_l.intValue_0()))) {
            $changed = $true
        }
        ([ImageBaseRotationAnimation]$this).setBasicColorP_1($basicColor_l)
        if ($changed) {
            $this.setColorProcessor = [SetColorProcessor]::getInstance_0()
            $this.updateImage_0()
        }
    }
    [void] changeBasicColor_1($basicColor_l) {
        $changed = $false
        if ((([JR]::isNull($this.getChangeBasicColor_0())) -or ($this.getChangeBasicColor_0().intValue_0() -ne $basicColor_l.intValue_0()))) {
            $changed = $true
        }
        ([ImageBaseRotationAnimation]$this).changeBasicColor_1($basicColor_l)
        if ($changed) {
            $this.changeColorProcessor = [ChangeColorProcessor]::getInstance_0()
            $this.updateImage_0()
        }
    }
    [void] setAlpha_1($alpha) {
        $changed = $false
        if ((-not [JR]::eq($this.alphaP, $alpha))) {
            $changed = $true
        }
        ([ImageBaseRotationAnimation]$this).setAlpha_1($alpha)
        if ($changed) {
            $this.alphaProcessor = [AlphaProcessor]::getInstance_0()
            $this.updateImage_0()
        }
    }
    [void] setScale_2($scaleX_l, $scaleY_l) {
        $this.scaleX = $scaleX_l
        $this.scaleY = $scaleY_l
        if ((($this.scaleX -ne $this.lastScaleX) -or ($this.scaleY -ne $this.lastScaleY))) {
            $this.scaleProcessor.update_8($this.realOriginalImage, $this.originalImageArray, $this.twoImages, $this.bufferedImageIndex, $this.scaleX, $this.scaleY, $this.maxScaleX, $this.maxScaleY)
            $this.updateImage_0()
        }
        $this.lastScaleX = $this.scaleX
        $this.lastScaleY = $this.scaleY
    }
    [void] setMaxScale_2($maxScaleX_l, $maxScaleY_l) {
        $this.maxScaleX = $maxScaleX_l
        $this.maxScaleY = $maxScaleY_l
        $this.scaleProcessor.update_8($this.realOriginalImage, $this.originalImageArray, $this.twoImages, $this.bufferedImageIndex, $this.scaleX, $this.scaleY, $this.maxScaleX, $this.maxScaleY)
        $this.updateImage_0()
    }
    [void] nextRotation_0() {
        ([ImageBaseRotationAnimation]$this).nextRotation_0()
        $this.updateImage_0()
    }
    [void] previousRotation_0() {
        ([ImageBaseRotationAnimation]$this).previousRotation_0()
        $this.updateImage_0()
    }
    [void] updateImage_0() {
        $this.imageRotationUtil.rotateImage_3($this.originalImageArray[0], $this.twoImages[$this.bufferedImageIndex], [JR]::i32($this.angleInfo.getAngle_0() + 90))
        $this.alphaProcessor.updateAlpha_5($this.imageModifierUtil, [NullImage]::NULL_IMAGE, $this.twoImages[$this.bufferedImageIndex], 0, $this.alphaP)
        $this.setColorProcessor.updateColor_5($this.imageModifierUtil, [NullImage]::NULL_IMAGE, $this.twoImages[$this.bufferedImageIndex], 0, $this.basicColor)
        $this.changeColorProcessor.updateColor_5($this.imageModifierUtil, [NullImage]::NULL_IMAGE, $this.twoImages[$this.bufferedImageIndex], 0, $this.changeBasicColorP)
        $this.swap_0()
    }
    [void] setFrame_1($index) {
        ([ImageBaseRotationAnimation]$this).setFrame_1($index)
        $this.updateImage_0()
    }
    [void] swap_0() {
        $this.imageToShow = $this.twoImages[$this.bufferedImageIndex]
        if (($this.bufferedImageIndex -eq 0)) {
            $this.bufferedImageIndex = 1
        } else {
            $this.bufferedImageIndex = 0
        }
    }
    [void] paintXY_3($graphics, $x, $y) {
        $graphics.drawImage_4($this.imageToShow, $x, $y, $this.anchor)
    }
    [void] close_0() {
        ([ImageBaseRotationAnimation]$this).close_0()
        $disposalUtil = [DisposalUtil]::getInstance_0()
        $size2 = $this.twoImages.Length
        $index = 0
        for (; ($index -lt $size2); $index++) {
            $disposalUtil.disposeImage_1($this.twoImages[$index])
        }
        $size = $this.originalImageArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $disposalUtil.disposeImage_1($this.originalImageArray[$index])
        }
        $disposalUtil.disposeImage_1($this.realOriginalImage)
        $disposalUtil.disposeImage_1($this.imageToShow)
    }
    [void] finalize_0() {
        ([ImageBaseRotationAnimation]$this).finalize_0()
        $disposalUtil = [DisposalUtil]::getInstance_0()
        $size2 = $this.twoImages.Length
        $index = 0
        for (; ($index -lt $size2); $index++) {
            $disposalUtil.disposeImage_1($this.twoImages[$index])
        }
        $size = $this.originalImageArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $disposalUtil.disposeImage_1($this.originalImageArray[$index])
        }
        $disposalUtil.disposeImage_1($this.realOriginalImage)
        $disposalUtil.disposeImage_1($this.imageToShow)
    }
}


