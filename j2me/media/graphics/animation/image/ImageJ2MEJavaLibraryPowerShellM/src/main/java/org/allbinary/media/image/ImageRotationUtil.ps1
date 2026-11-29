# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageRotationUtil : JObject {
    [object] $anchor = 0
    static [object] $instance = $null

    static ImageRotationUtil() {
        [ImageRotationUtil]::instance = [ImageRotationUtil]::new().jinit_ImageRotationUtil_0()
    }

    [void] initFields_ImageRotationUtil() {
        $this.anchor = [Anchor]::TOP_LEFT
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
        return $originalImage
        return $null
    }
}


