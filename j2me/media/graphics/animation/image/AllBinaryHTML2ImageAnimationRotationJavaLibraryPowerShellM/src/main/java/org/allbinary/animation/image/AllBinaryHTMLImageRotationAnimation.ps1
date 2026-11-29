# Generated Code Do Not Modify
# package org.allbinary.animation.image

class AllBinaryHTMLImageRotationAnimation : ImageBaseRotationAnimation {
    [object] $imageRotationUtil = $null
    [object] $imageModifierUtil = $null
    [object] $originalImage = $null
    [object] $twoImages = $null
    [object] $canvasSurfaceArray = $null
    [object] $imageToShow = $null
    [object] $bufferedImageIndex = 0
    [object] $alphaProcessor = $null

    [void] initFields_AllBinaryHTMLImageRotationAnimation() {
        $this.imageRotationUtil = [ImageRotationUtil]::getInstance_0()
        $this.imageModifierUtil = [ImageModifierUtil]::getInstanceOrCreate_0()
        $this.twoImages = [object[]]::new(2)
        $this.canvasSurfaceArray = [object[]]::new(2)
        $this.alphaProcessor = [AlphaBaseProcessor]::getInstance_0()
    }
    [object] jinit_AllBinaryHTMLImageRotationAnimation_5($originalImage_l, $image_l, $angleInfo_l, $totalAngle, $animationBehavior) {
        $this.jinit_ImageBaseRotationAnimation_4($image_l, $angleInfo_l, $totalAngle, $animationBehavior)
        $this.initFields_AllBinaryHTMLImageRotationAnimation()
        $this.originalImage = $originalImage_l
        $this.imageToShow = $image_l
        $this.twoImages[0] = $image_l
        $this.twoImages[1] = [ImageCopyUtil]::getInstance_0().createImage_1($image_l)
        $this.canvasSurfaceArray[0] = $this.getCanvasSurface_1($this.twoImages[0])
        $this.canvasSurfaceArray[1] = $this.getCanvasSurface_1($this.twoImages[1])
        return $this
    }
    [object] getCanvasSurface_1($image_l) {
        $htmlImage = $image_l
        $canvasImage = $htmlImage.getImage_0()
        $playN = [PlayN]::getInstance_0()
        $htmlGraphics = $playN.graphics_0()
        $canvas = $htmlGraphics.get_1($canvasImage)
        $canvas.translate_2([JR]::idiv($this.originalImage.getWidth_0(), 2), [JR]::idiv($this.originalImage.getHeight_0(), 2))
        return $canvas
        return $null
    }
    [void] setBasicColorP_1($basicColor_l) {
        $changed = $false
        if ((([JR]::isNull($this.getBasicColorP_0())) -or ($this.getBasicColorP_0().intValue_0() -ne $basicColor_l.intValue_0()))) {
            $changed = $true
        }
        ([ImageBaseRotationAnimation]$this).setBasicColorP_1($basicColor_l)
        if ($changed) {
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
    [void] nextRotation_0() {
        ([ImageBaseRotationAnimation]$this).nextRotation_0()
        $this.updateImage_0()
    }
    [void] previousRotation_0() {
        ([ImageBaseRotationAnimation]$this).previousRotation_0()
        $this.updateImage_0()
    }
    [void] updateImage_0() {
        $canvasSurface = $this.canvasSurfaceArray[$this.bufferedImageIndex]
        $canvasSurface.save_0()
        $this.imageRotationUtil.rotateImageCanvasSurfaceClear_4($this.originalImage, $this.twoImages[$this.bufferedImageIndex], $canvasSurface, [JR]::i32($this.angleInfo.getAngle_0() + 90))
        $this.alphaProcessor.setAlpha_4($this.imageModifierUtil, $this.originalImage, $this.twoImages[$this.bufferedImageIndex], $this.alphaP)
        $this.imageRotationUtil.drawImage_3($this.originalImage, $this.imageToShow, $canvasSurface)
        $canvasSurface.restore_0()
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
}


