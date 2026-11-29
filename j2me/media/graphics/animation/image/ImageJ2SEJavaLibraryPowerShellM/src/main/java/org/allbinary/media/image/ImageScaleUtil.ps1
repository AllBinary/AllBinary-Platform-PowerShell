# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageScaleUtil : JObject {
    [object] $imageUtil = $null
    [object] $imageJ2SEUtil = $null
    [object] $imageCreationUtil = $null
    static [object] $instance = $null

    static ImageScaleUtil() {
        [ImageScaleUtil]::instance = [ImageScaleUtil]::new().jinit_ImageScaleUtil_0()
    }

    [void] initFields_ImageScaleUtil() {
        $this.imageUtil = [ImageUtil]::getInstance_0()
        $this.imageJ2SEUtil = [ImageJ2SEUtil]::getInstance_0()
        $this.imageCreationUtil = [ImageCreationUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [ImageScaleUtil]::instance
        return $null
    }
    [object] jinit_ImageScaleUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageScaleUtil()
        return $this
    }
    [object] createImage2_7($imageCache, $originalImage, $scaleNominatorX, $scaleDenominatorX, $scaleNominatorY, $scaleDenominatorY, $cached) {
        return $this.createImage3_8($imageCache, $originalImage, $scaleNominatorX, $scaleDenominatorX, $scaleNominatorY, $scaleDenominatorY, $cached, $true)
        return $null
    }
    [object] createImage3_8($imageCache, $originalImage, $scaleNominatorX, $scaleDenominatorX, $scaleNominatorY, $scaleDenominatorY, $cached, $mutable) {
        $width = $originalImage.getWidth_0()
        $height = $originalImage.getHeight_0()
        $scaleX = [JR]::f32($scaleNominatorX / $scaleDenominatorX)
        $scaleY = [JR]::f32($scaleNominatorY / $scaleDenominatorY)
        $image = $null
        if ($cached) {
            $image = $imageCache.get_3([JR]::getClass($this).getName_0(), [JR]::d2i(([JR]::f32([JR]::f32($width) * $scaleX))), [JR]::d2i(([JR]::f32([JR]::f32($height) * $scaleY))))
        } else {
            $image = $imageCache.get_3('createImage', [JR]::d2i(([JR]::f32([JR]::f32($width) * $scaleX))), [JR]::d2i(([JR]::f32([JR]::f32($height) * $scaleY))))
        }
        $this.scale_5($originalImage, $image, $scaleX, $scaleY, $true)
        return $image
        return $null
    }
    [void] scale2_8($originalImage, $originalImageArray, $ximageToShowArray, $unused, $scaleX, $scaleY, $maxScaleX, $maxScaleY) {
        if ((([JR]::f32($maxScaleX * [JR]::f32($originalImage.getWidth_0())) -gt [JR]::f32($originalImageArray[0].getWidth_0())) -or ([JR]::f32($maxScaleY * [JR]::f32($originalImage.getHeight_0())) -gt [JR]::f32($originalImageArray[0].getHeight_0())))) {
            $originalImageArray[0] = $this.imageCreationUtil.createImage_4($originalImage.getWidth_0(), $originalImage.getHeight_0(), $maxScaleX, $maxScaleY)
        }
        $this.scale_5($originalImage, $originalImageArray[0], $scaleX, $scaleY, $false)
    }
    [void] scale_5($originalImage, $newMaxSizeImage, $scaleX, $scaleY, $clear) {
        $bufferedImage = $this.imageUtil.getBufferedImage_1($originalImage)
        $newBufferedImage = $this.imageUtil.getBufferedImage_1($newMaxSizeImage)
        $at = [AffineTransform]::getScaleInstance_2($scaleX, $scaleY)
        $g = $newBufferedImage.createGraphics_0()
        if ($clear) {
            $g.setBackground_1($this.imageJ2SEUtil.TRANSPARENT_COLOR)
            $g.clearRect_4(0, 0, $newBufferedImage.getWidth_0(), $newBufferedImage.getHeight_0())
        }
        $g.drawRenderedImage_2($bufferedImage, $at)
        $g.dispose_0()
    }
}


