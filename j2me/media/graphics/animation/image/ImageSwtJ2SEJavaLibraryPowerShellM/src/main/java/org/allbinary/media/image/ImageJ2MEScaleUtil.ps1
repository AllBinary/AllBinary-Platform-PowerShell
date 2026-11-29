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
        $scaledImages = [object[]]::new($images.Length)
        $index = $images.Length
        for (; ((--$index) -ge 0); ) {
            $scaledImages[$index] = $this.scale_3($images[$index], $width, $height)
        }
        return $scaledImages
        return $null
    }
    [object] scale_3($image, $width, $height) {
        $scaledImage = [ImageCopyUtil]::getInstance_0().createImageWH_4($image, $width, $height, $true)
        return $scaledImage
        return $null
    }
}


