# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageJ2MEScaleUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static ImageJ2MEScaleUtil() {
        [ImageJ2MEScaleUtil]::instance = [ImageJ2MEScaleUtil]::new().jinit_ImageJ2MEScaleUtil_0()
    }

    [void] initFields_ImageJ2MEScaleUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [ImageJ2MEScaleUtil]::instance
        return $null
    }
    [object] jinit_ImageJ2MEScaleUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageJ2MEScaleUtil()
        return $this
    }
    [object] scaleArray_3($images, $width, $height) {
        $scaledImages = [object[]]::new($images.Length)
        $index = $images.Length
        for (; ((--$index) -ge 0); ) {
            $scaledImages[$index] = $this.scale_3($images[$index], $width, $height)
        }
        return $scaledImages
        return $null
    }
    [object] scale_3($image, $width, $height) {
        $originalPlayNImage = $null
        if ($image.isMutable_0()) {
            $originalHTMLImage = $image
            $originalPlayNImage = $originalHTMLImage.getImage_0()
        } else {
            $originalHTMLImage = $image
            $originalPlayNImage = $originalHTMLImage.getImage_0()
        }
        $scaledImage = [Image]::createImageWH_2($width, $height)
        $htmlImage = $scaledImage
        $scaledPlayNImage = $htmlImage.getImage_0()
        $canvas = ([PlayN]::getInstance_0().graphics_0()).get_1($scaledPlayNImage)
        $canvas.drawScale_9($originalPlayNImage, 0, 0, $scaledImage.getWidth_0(), $scaledImage.getHeight_0(), 0, 0, $image.getWidth_0(), $image.getHeight_0())
        return $scaledImage
        return $null
    }
}


