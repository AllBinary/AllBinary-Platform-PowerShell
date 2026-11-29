# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageRotationUtil : JObject {
    [object] $playnUtil = $null
    static [object] $instance = $null

    static ImageRotationUtil() {
        [ImageRotationUtil]::instance = [ImageRotationUtil]::new().jinit_ImageRotationUtil_0()
    }

    [void] initFields_ImageRotationUtil() {
        $this.playnUtil = [HTMLPlaynUtil]::getInstance_0()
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
    [object] rotateImage_3($originalImage, $image, $totalAngle) {
        if ($image.isMutable_0()) {
            $htmlImage = $image
            $canvasImage = $htmlImage.getImage_0()
            $canvas = $this.playnUtil.getCanvas_1($canvasImage)
            $canvas.save_0()
            $canvas.clear_0()
            $canvas.translate_2([JR]::idiv($originalImage.getWidth_0(), 2), [JR]::idiv($originalImage.getHeight_0(), 2))
            $image2 = $this.rotateImageCanvasSurface_4($originalImage, $image, $canvas, $totalAngle)
            $this.drawImage_3($originalImage, $image, $canvas)
            $canvas.restore_0()
            return $image2
        } else {
            return $null
        }
        return $null
    }
    [object] rotateImageCanvasSurfaceClear_4($originalImage, $image, $canvasSurface, $totalAngle) {
        if ($image.isMutable_0()) {
            $canvasSurface.translate_2([JR]::idiv([JR]::i32(-$originalImage.getWidth_0()), 2), [JR]::idiv([JR]::i32(-$originalImage.getHeight_0()), 2))
            $canvasSurface.clear_0()
            $canvasSurface.translate_2([JR]::idiv($originalImage.getWidth_0(), 2), [JR]::idiv($originalImage.getHeight_0(), 2))
            return $this.rotateImageCanvasSurface_4($originalImage, $image, $canvasSurface, $totalAngle)
        } else {
            return $null
        }
        return $null
    }
    [object] rotateImageCanvasSurface_4($originalImage, $image, $canvasSurface, $totalAngle) {
        if ($image.isMutable_0()) {
            $canvasSurface.rotate_1([JR]::f32([JMath]::toRadians_1($totalAngle)))
            return $image
        } else {
            return $null
        }
        return $null
    }
    [void] drawImage_3($originalImage, $image, $canvasSurface) {
        $originalPlayNImage = $null
        if ($originalImage.isMutable_0()) {
            $originalHTMLImage = $originalImage
            $originalPlayNImage = $originalHTMLImage.getImage_0()
        } else {
            $originalHTMLImage = $originalImage
            $originalPlayNImage = $originalHTMLImage.getImage_0()
        }
        $canvasSurface.draw_3($originalPlayNImage, [JR]::idiv([JR]::i32(-$originalImage.getWidth_0()), 2), [JR]::idiv([JR]::i32(-$originalImage.getHeight_0()), 2))
    }
    [object] createRotatedImage_2($originalImage, $rotationInDegrees) {
        $image = [ImageCreationUtil]::getInstance_0().createImageWH_2($originalImage.getWidth_0(), $originalImage.getHeight_0())
        $rotatedImage = $this.rotateImage_3($originalImage, $image, $rotationInDegrees)
        if (([JR]::isNull($rotatedImage))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Not Mutable'))
        }
        return $rotatedImage
        return $null
    }
}


