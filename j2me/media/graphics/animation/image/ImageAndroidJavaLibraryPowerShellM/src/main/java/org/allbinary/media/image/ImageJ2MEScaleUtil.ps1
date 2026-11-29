# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageJ2MEScaleUtil : JObject {
    static [object] $instance = $null

    static ImageJ2MEScaleUtil() {
        [ImageJ2MEScaleUtil]::instance = [ImageJ2MEScaleUtil]::new().jinit_ImageJ2MEScaleUtil_0()
    }

    [void] initFields_ImageJ2MEScaleUtil() {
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
        $index = 0
        for (; ($index -lt $images.Length); $index++) {
            $image = $images[$index]
            $images[$index] = [ImageScaleUtil]::getInstance_0().createImage2_7([GameFeatureImageCacheFactory]::getInstance_0(), $image, [JR]::f32([JR]::f32($width) / 2.0), [JR]::f32($image.getWidth_0()), [JR]::f32($height), [JR]::f32($image.getHeight_0()), $false)
        }
        return $images
        return $null
    }
    [object] scale_3($image, $width, $height) {
        return [ImageScaleUtil]::getInstance_0().createImage2_7([GameFeatureImageCacheFactory]::getInstance_0(), $image, [JR]::f32($width), [JR]::f32($image.getWidth_0()), [JR]::f32($height), [JR]::f32($image.getHeight_0()), $false)
        return $null
    }
}


