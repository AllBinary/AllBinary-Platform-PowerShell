# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageModifierUtil : JObject {
    [object] $imageUtil = $null
    [object] $colorArray = $null
    static [object] $instance = $null

    static ImageModifierUtil() {
        [ImageModifierUtil]::instance = [ImageModifierUtil]::new().jinit_ImageModifierUtil_0()
    }

    [void] initFields_ImageModifierUtil() {
        $this.imageUtil = [ImageUtil]::getInstance_0()
        $this.colorArray = [int[]]::new(1)
    }

    [object] jinit_ImageModifierUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageModifierUtil()
        return $this
    }
    static [object] getInstanceOrCreate_0() {
        return [ImageModifierUtil]::instance
        return $null
    }
    [void] setBasicColorP_1($basicColor) {
    }
    [void] setColor_4($unusedOriginalImage, $image, $imageIndex, $basicColor) {
        $newBufferedImage = $this.imageUtil.getBufferedImage_1($image)
        $r = $basicColor.red
        $g = $basicColor.green
        $b = $basicColor.blue
        $width = $image.getWidth_0()
        $height = $image.getHeight_0()
        $colorModel = $null
        $dataElements = $null
        $ax = 0
        $rx = 0
        $gx = 0
        $bx = 0
        $index = 0
        for (; ($index -lt $width); $index++) {
            $index2 = 0
            for (; ($index2 -lt $height); $index2++) {
                $colorModel = $newBufferedImage.getColorModel_0()
                $dataElements = $newBufferedImage.getRaster_0().getDataElements_3($index, $index2, $null)
                $ax = $colorModel.getAlpha_1($dataElements)
                $rx = $colorModel.getRed_1($dataElements)
                $gx = $colorModel.getGreen_1($dataElements)
                $bx = $colorModel.getBlue_1($dataElements)
                if (((($rx -ne 0) -or ($gx -ne 0)) -or ($bx -ne 0))) {
                    $newBufferedImage.setRGB_3($index, $index2, ((((([int]$ax -shl 24)) -bor (([int]$r -shl 16))) -bor (([int]$g -shl 8))) -bor ($b)))
                }
            }
        }
    }
    [void] changeColor_4($unusedOriginalImage, $image, $imageIndex, $basicColor) {
        $newBufferedImage = $this.imageUtil.getBufferedImage_1($image)
        $MAX = 255.0
        $r = [JR]::f32(([JR]::f32($basicColor.red)) / $MAX)
        $g = [JR]::f32(([JR]::f32($basicColor.green)) / $MAX)
        $b = [JR]::f32(([JR]::f32($basicColor.blue)) / $MAX)
        $width = $image.getWidth_0()
        $height = $image.getHeight_0()
        $colorModel = $null
        $dataElements = $null
        $ax = 0
        $rx = 0
        $gx = 0
        $bx = 0
        $index = 0
        for (; ($index -lt $width); $index++) {
            $index2 = 0
            for (; ($index2 -lt $height); $index2++) {
                $colorModel = $newBufferedImage.getColorModel_0()
                $dataElements = $newBufferedImage.getRaster_0().getDataElements_3($index, $index2, $null)
                $ax = $colorModel.getAlpha_1($dataElements)
                $rx = $colorModel.getRed_1($dataElements)
                $gx = $colorModel.getGreen_1($dataElements)
                $bx = $colorModel.getBlue_1($dataElements)
                $rx = [JR]::d2i([JR]::f32($rx * $r))
                $gx = [JR]::d2i([JR]::f32($gx * $g))
                $bx = [JR]::d2i([JR]::f32($bx * $b))
                $newBufferedImage.setRGB_3($index, $index2, ((((([int]$ax -shl 24)) -bor (([int]$rx -shl 16))) -bor (([int]$gx -shl 8))) -bor ($bx)))
            }
        }
    }
    [void] setAlpha_4($unusedOriginalImage, $image, $imageIndex, $alphaInt) {
        $alpha = [JR]::i8($alphaInt)
        $newBufferedImage = $this.imageUtil.getBufferedImage_1($image)
        $width = $image.getWidth_0()
        $height = $image.getHeight_0()
        $raster = $newBufferedImage.getAlphaRaster_0()
        $index = 0
        for (; ($index -lt $width); $index++) {
            $index2 = 0
            for (; ($index2 -lt $height); $index2++) {
                $raster.getPixel_3($index, $index2, $this.colorArray)
                $this.colorArray[0] = ($alpha -band $this.colorArray[0])
                $raster.setPixel_3($index, $index2, $this.colorArray)
            }
        }
    }
    [object] getImageArray_1($originalImageArray) {
        try {
            $newImageArray = [object[]]::new($originalImageArray.Length)
            $size = $newImageArray.Length
            $originalImage = $null
            $index = 0
            for (; ($index -lt $size); $index++) {
                $originalImage = $originalImageArray[$index]
                $image = [ImageCreationUtil]::getInstance_0().createImageWH_2($originalImage.getWidth_0(), $originalImage.getHeight_0())
                $image.getGraphics_0().drawImage_4($originalImage, 0, 0, [Anchor]::TOP_LEFT)
                $newImageArray[$index] = $image
            }
            return $newImageArray
        } catch {
            $jcaughtN75001 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75001, [Exception])) {
                $e = $jcaughtN75001
            $commonStrings = [CommonStrings]::getInstance_0()
            [PreLogUtil]::putOE_4($commonStrings.EXCEPTION, $this, 'getImageArray', $e)
            return $originalImageArray
            } else {
                throw $jcaughtN75001
            }
        }
        return $null
    }
    [void] handleImage_3($imageArray, $index, $image) {
    }
    [void] reset_0() {
    }
}


