# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageScaleUtil : JObject {
    static [object] $instance = $null

    static ImageScaleUtil() {
        [ImageScaleUtil]::instance = [ImageScaleUtil]::new().jinit_ImageScaleUtil_0()
    }

    [void] initFields_ImageScaleUtil() {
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
        $scaleX = [JR]::f32($scaleNominatorX / $scaleDenominatorX)
        $scaleY = [JR]::f32($scaleNominatorY / $scaleDenominatorY)
        return $this.createImage_5($imageCache, $originalImage, $scaleX, $scaleY, $cached)
        return $null
    }
    [object] createImage_5($imageCache, $originalImage, $scaleX, $scaleY, $cached) {
        return $this.createImageInternal_3($originalImage, $scaleX, $scaleY)
        return $null
    }
    [object] createImageInternal_3($originalImage, $scaleX, $scaleY) {
        $image = [ImageCreationUtil]::getInstance_0().getInstance_2([JR]::d2i(([JR]::f32([JR]::f32($originalImage.getWidth_0()) * $scaleX))), [JR]::d2i(([JR]::f32([JR]::f32($originalImage.getHeight_0()) * $scaleY))))
        if ($image.isMutable_0()) {
            $originalPlayNImage = $null
            if ($originalImage.isMutable_0()) {
                $originalHTMLImage = $originalImage
                $originalPlayNImage = $originalHTMLImage.getImage_0()
            } else {
                $originalHTMLImage = $originalImage
                $originalPlayNImage = $originalHTMLImage.getImage_0()
            }
            $htmlImage = $image
            $canvasImage = $htmlImage.getImage_0()
            $canvasSurface = $htmlImage.getCanvasSurface_1($canvasImage)
            $canvasSurface.drawImage_9($originalPlayNImage, 0, 0, $image.getWidth_0(), $image.getHeight_0(), 0, 0, $originalPlayNImage.width_0(), $originalPlayNImage.height_0())
            return $image
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Not Mutable'))
        }
        return $null
    }
}


