# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageRotationUtil : JObject {
    [object] $imageJ2SERotationUtil = $null
    static [object] $instance = $null

    static ImageRotationUtil() {
        [ImageRotationUtil]::instance = [ImageRotationUtil]::new().jinit_ImageRotationUtil_0()
    }

    [void] initFields_ImageRotationUtil() {
        $this.imageJ2SERotationUtil = [ImageJ2SERotationUtil]::getInstance_0()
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
    [void] rotateImage_3($originalImage, $image, $totalAngle) {
        if ($image.isMutable_0()) {
            $j2seImage = $image
            $newBufferedImage = $j2seImage.getImage_0()
            $originalAwtImage = $null
            if ($originalImage.isMutable_0()) {
                $originalJ2SEImage = $originalImage
                $originalAwtImage = $originalJ2SEImage.getImage_0()
            } else {
                $originalJ2SEImage = $originalImage
                $originalAwtImage = $originalJ2SEImage.getImage_0()
            }
            $this.imageJ2SERotationUtil.rotateImage_3($originalAwtImage, $newBufferedImage, $totalAngle)
        } else {
            [PreLogUtil]::putOE_4('Not Mutable', $this, 'getRotatedImage', [Exception]::new().jinit_Exception_0())
        }
    }
    [object] createRotatedImage_2($originalImage, $rotationInDegrees) {
        $image = [ImageCreationUtil]::getInstance_0().createImageWH_2($originalImage.getWidth_0(), $originalImage.getHeight_0())
        if ($image.isMutable_0()) {
            $originalAwtImage = $null
            if ($originalImage.isMutable_0()) {
                $originalJ2SEImage = $originalImage
                $originalAwtImage = $originalJ2SEImage.getImage_0()
            } else {
                $originalJ2SEImage = $originalImage
                $originalAwtImage = $originalJ2SEImage.getImage_0()
            }
            $j2seImage = $image
            $newBufferedImage = $j2seImage.getImage_0()
            $bufferedImage = $this.imageJ2SERotationUtil.createRotatedImage_3($originalAwtImage, $newBufferedImage, $rotationInDegrees)
            return $image
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Not Mutable'))
        }
        return $null
    }
}


