# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageRotationUtil : JObject {
    static [object] $instance = $null

    static ImageRotationUtil() {
        [ImageRotationUtil]::instance = [ImageRotationUtil]::new().jinit_ImageRotationUtil_0()
    }

    [void] initFields_ImageRotationUtil() {
    }
    static [object] getInstance_0() {
        return [ImageRotationUtil]::instance
        return $null
    }
    [object] jinit_ImageRotationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageRotationUtil()
        return $this
    }
    [object] createRotatedImage_2($originalImage, $rotationInDegrees) {
        $image = [ImageCreationUtil]::getInstance_0().getInstance_2($originalImage.getWidth_0(), $originalImage.getHeight_0())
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
            $canvasSurface.translate_2([JR]::div($originalPlayNImage.width_0(), 2), [JR]::div($originalPlayNImage.height_0(), 2))
            $canvasSurface.rotate_1([JR]::f32([JMath]::toRadians_1($rotationInDegrees)))
            $canvasSurface.drawImage_3($originalPlayNImage, [JR]::div((-$originalPlayNImage.width_0()), 2), [JR]::div((-$originalPlayNImage.height_0()), 2))
            return $image
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Not Mutable'))
        }
        return $null
    }
}


