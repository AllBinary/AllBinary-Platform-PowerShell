# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageCreationUtil : JObject {
    static [object] $instance = $null

    static ImageCreationUtil() {
        [ImageCreationUtil]::instance = [ImageCreationUtil]::new().jinit_ImageCreationUtil_0()
    }

    [void] initFields_ImageCreationUtil() {
    }
    static [object] getInstance_0() {
        return [ImageCreationUtil]::instance
        return $null
    }
    [object] jinit_ImageCreationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageCreationUtil()
        return $this
    }
    [object] createImageWH_2($width, $height) {
        $image = [GameFeatureImageCacheFactory]::getInstance_0().get_3([JR]::getClass($this).getName_0(), $width, $height)
        return $image
        return $null
    }
    [object] createImage_4($width, $height, $maxScaleX, $maxScaleY) {
        $image = [GameFeatureImageCacheFactory]::getInstance_0().get_3([JR]::getClass($this).getName_0(), [JR]::i32([JR]::d2i(([JR]::f32([JR]::f32($width) * $maxScaleX))) + 1), [JR]::i32([JR]::d2i(([JR]::f32([JR]::f32($height) * $maxScaleY))) + 1))
        return $image
        return $null
    }
}


