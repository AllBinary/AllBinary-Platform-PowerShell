# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageModifierUtil : JObject {
    [object] $logUtil = $null
    [object] $imageCopyUtil = $null
    [object] $features = $null
    static [object] $instance = $null

    static ImageModifierUtil() {
        [ImageModifierUtil]::instance = [ImageModifierUtil]::new().jinit_ImageModifierUtil_0()
    }

    [void] initFields_ImageModifierUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.imageCopyUtil = [ImageCopyUtil]::getInstance_0()
        $this.features = [Features]::getInstance_0()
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
        $newBufferedImage = $null
        if ($image.isMutable_0()) {
            $swtImage = $image
            $newBufferedImage = $swtImage.getImage_0()
        } else {
            $swtImage = $image
            $newBufferedImage = $swtImage.getImage_0()
        }
        $r = $basicColor.red
        $g = $basicColor.green
        $b = $basicColor.blue
        $width = $image.getWidth_0()
        $height = $image.getHeight_0()
        $imageData = $newBufferedImage.getImageData_0()
        if (($imageData.depth -eq 24)) {
            $rx = 0
            $gx = 0
            $bx = 0
            $index3 = 0
            $index = 0
            for (; ($index -lt $width); $index++) {
                $index2 = 0
                for (; ($index2 -lt $height); $index2++) {
                    $index3 = [JR]::i32(([JR]::imul($index2, $imageData.bytesPerLine)) + ([JR]::imul($index, 4)))
                    $rx = ([int](($imageData.data[$index3] -band 0xFF)) -shl 16)
                    $gx = ([int](($imageData.data[[JR]::i32($index3 + 1)] -band 0xFF)) -shl 8)
                    $bx = (($imageData.data[[JR]::i32($index3 + 2)] -band 0xFF))
                    if (((($rx -ne 0) -or ($gx -ne 0)) -or ($bx -ne 0))) {
                        $imageData.data[$index3] = [JR]::i8($r)
                        $imageData.data[[JR]::i32($index3 + 1)] = [JR]::i8($g)
                        $imageData.data[[JR]::i32($index3 + 2)] = [JR]::i8($b)
                    }
                }
            }
        }
    }
    [void] changeColor_4($unusedOriginalImage, $image, $imageIndex, $basicColor) {
        if ($this.features.isFeature_1([OpenGLFeatureFactory]::getInstance_0().OPENGL)) {
            if (($image.getType_0() -ge [OpenGLESImage]::TYPE)) {
                $openGLESImage = [SwtOpenGLESImageBridge]::getOpenGLESImage_1($image)
                $openGLESImage.imageProcessor = [ModifierOpenGLESImageProcessor]::getInstance_0()
                $openGLESImage.openGLESImageProperties.redf = $basicColor.getRedComponent_0()
                $openGLESImage.openGLESImageProperties.greenf = $basicColor.getGreenComponent_0()
                $openGLESImage.openGLESImageProperties.bluef = $basicColor.getBlueComponent_0()
                return
            }
        }
        $newBufferedImage = $null
        if ($image.isMutable_0()) {
            $swtImage = $image
            $newBufferedImage = $swtImage.getImage_0()
        } else {
            $swtImage = $image
            $newBufferedImage = $swtImage.getImage_0()
        }
        $MAX = 255.0
        $r = [JR]::f32(([JR]::f32($basicColor.red)) / $MAX)
        $g = [JR]::f32(([JR]::f32($basicColor.green)) / $MAX)
        $b = [JR]::f32(([JR]::f32($basicColor.blue)) / $MAX)
        $rx = 0
        $gx = 0
        $bx = 0
        $imageData = $newBufferedImage.getImageData_0()
        if (($imageData.depth -eq 24)) {
            $size = $imageData.data.Length
            $index = 0
            for (; ($index -lt $size); $index = [JR]::i32($index + 4)) {
                $rx = ([int](($imageData.data[$index] -band 0xFF)) -shl 16)
                $gx = ([int](($imageData.data[[JR]::i32($index + 1)] -band 0xFF)) -shl 8)
                $bx = (($imageData.data[[JR]::i32($index + 2)] -band 0xFF))
                $rx = [JR]::d2i([JR]::f32($rx * $r))
                $gx = [JR]::d2i([JR]::f32($gx * $g))
                $bx = [JR]::d2i([JR]::f32($bx * $b))
                $imageData.data[$index] = [JR]::i8($rx)
                $imageData.data[[JR]::i32($index + 1)] = [JR]::i8($gx)
                $imageData.data[[JR]::i32($index + 2)] = [JR]::i8($bx)
            }
        }
    }
    [void] setAlpha_4($unusedOriginalImage, $image, $imageIndex, $alphaInt) {
        if ($this.features.isFeature_1([OpenGLFeatureFactory]::getInstance_0().OPENGL)) {
            if (($image.getType_0() -ge [OpenGLESImage]::TYPE)) {
                $openGLESImage = [SwtOpenGLESImageBridge]::getOpenGLESImage_1($image)
                $openGLESImage.imageProcessor = [ModifierOpenGLESImageProcessor]::getInstance_0()
                $openGLESImage.openGLESImageProperties.alphaf = [JR]::f32(([JR]::f32($alphaInt)) / [JR]::f32(255.0))
                return
            }
        }
        $this.setAlphaSWT_2($image, $alphaInt)
    }
    [void] setAlphaSWT_2($image, $alphaInt) {
        $alpha = [JR]::i8($alphaInt)
        $newBufferedImage = $null
        if ($image.isMutable_0()) {
            $swtImage = $image
            $newBufferedImage = $swtImage.getImage_0()
        } else {
            $swtImage = $image
            $newBufferedImage = $swtImage.getImage_0()
        }
        $newBufferedImage.getImageData_0().alpha = $alpha
    }
    [object] getImageArray_1($originalImageArray) {
        try {
            $newImageArray = [object[]]::new($originalImageArray.Length)
            $size = $newImageArray.Length
            $originalImage = $null
            $index = 0
            for (; ($index -lt $size); $index++) {
                $originalImage = $originalImageArray[$index]
                $image = $this.imageCopyUtil.createImage_1($originalImage)
                $newImageArray[$index] = $image
            }
            return $newImageArray
        } catch {
            $jcaughtN78402 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78402, [Exception])) {
                $e = $jcaughtN78402
            $commonStrings = [CommonStrings]::getInstance_0()
            [PreLogUtil]::putOE_4($commonStrings.EXCEPTION, $this, 'getImageArray', $e)
            return $originalImageArray
            } else {
                throw $jcaughtN78402
            }
        }
        return $null
    }
    [void] handleImage_3($imageArray, $index, $image) {
    }
    [void] reset_0() {
    }
}


