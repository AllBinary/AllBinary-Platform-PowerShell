# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageToRotationImageArrayUtil : JObject {
    static [object] $instance = $null

    static ImageToRotationImageArrayUtil() {
        [ImageToRotationImageArrayUtil]::instance = [ImageToRotationImageArrayUtil]::new().jinit_ImageToRotationImageArrayUtil_0()
    }

    [void] initFields_ImageToRotationImageArrayUtil() {
    }
    static [object] getInstance_0() {
        return [ImageToRotationImageArrayUtil]::instance
        return $null
    }
    [object] jinit_ImageToRotationImageArrayUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageToRotationImageArrayUtil()
        return $this
    }
    [object] generate_3($image, $angleIncrement, $totalAngle) {
        $imageRotationUtil = [ImageRotationUtil]::getInstance_0()
        $totalFrames = [JR]::idiv($totalAngle, $angleIncrement)
        $imageArray = [object[]]::new($totalFrames)
        $imageArray[0] = $image
        $index = 1
        for (; ($index -lt $totalFrames); $index++) {
            $imageArray[$index] = $imageRotationUtil.createRotatedImage_2($image, [JR]::imul($index, $angleIncrement))
        }
        return $imageArray
        return $null
    }
}


