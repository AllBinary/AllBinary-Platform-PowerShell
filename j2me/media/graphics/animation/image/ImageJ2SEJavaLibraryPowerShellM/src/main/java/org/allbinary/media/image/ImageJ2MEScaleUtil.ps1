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
        $sourceWidth = $image.getWidth_0()
        $sourceHeight = $image.getHeight_0()
        $originalData = [int[]]::new([JR]::imul($image.getWidth_0(), $image.getHeight_0()))
        $image.getRGB_7($originalData, 0, $image.getWidth_0(), 0, 0, $image.getWidth_0(), $image.getHeight_0())
        $scaledData = [int[]]::new([JR]::imul($width, $height))
        $heightRatioFactor = [JR]::idiv(([JR]::imul(8, $sourceHeight)), $height)
        $widthRatioFactor = [JR]::idiv(([JR]::imul(8, $sourceWidth)), $width)
        $scaledIndex = [JR]::i32($scaledData.Length - 1)
        $dx = 0
        $dy = 0
        $index = $height
        for (; ((--$index) -ge 0); ) {
            $dy = ([int]([JR]::imul($index, $heightRatioFactor)) -shr 3)
            $index2 = $width
            for (; ((--$index2) -ge 0); ) {
                $dx = ([int]([JR]::imul($index2, $widthRatioFactor)) -shr 3)
                $scaledData[($scaledIndex--)] = $originalData[[JR]::i32(([JR]::imul($sourceWidth, $dy)) + $dx)]
            }
        }
        $scaledImage = [Image]::createRGBImage_4($scaledData, $width, $height, $true)
        return $scaledImage
        return $null
    }
}


