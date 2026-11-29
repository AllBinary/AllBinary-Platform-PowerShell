# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageUtil : JObject {
    [object] $commonStrings = $null
    [object] $commonSeps = $null
    [object] $IIOIMAGE_POOL_NAME = $null
    [object] $CREATE_BUFFERED_IMAGE = $null
    static [object] $instance = $null

    static ImageUtil() {
        [ImageUtil]::instance = [ImageUtil]::new().jinit_ImageUtil_0()
    }

    [void] initFields_ImageUtil() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.IIOIMAGE_POOL_NAME = 'IIOIMAGE_POOL_NAME'
        $this.CREATE_BUFFERED_IMAGE = 'createBufferedImage'
    }
    static [object] getInstance_0() {
        return [ImageUtil]::instance
        return $null
    }
    [object] jinit_ImageUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageUtil()
        return $this
    }
    [object] getDefaultConfiguration_0() {
        $ge = [GraphicsEnvironment]::getLocalGraphicsEnvironment_0()
        $gd = $ge.getDefaultScreenDevice_0()
        return $gd.getDefaultConfiguration_0()
        return $null
    }
    [object] create_2($width, $height) {
        $graphicsConfiguration = $this.getDefaultConfiguration_0()
        return $graphicsConfiguration.createCompatibleImage_3($width, $height, [Transparency]::TRANSLUCENT)
        return $null
    }
    [object] createBufferedImageForResize_3($bufferedImageArray, $percent, $scale) {
        $size = $bufferedImageArray.Length
        $scaledBufferedImageArray = [object[]]::new($size)
        $bufferedImage = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $bufferedImage = $bufferedImageArray[$index]
            $newWidth = ([JR]::idiv([JR]::imul($bufferedImage.getWidth_0(), $percent), 100))
            $newHeight = ([JR]::idiv([JR]::imul($bufferedImage.getHeight_0(), $percent), 100))
            $scaledBufferedImageArray[$index] = $this.createBufferedImage_4($bufferedImage, $newWidth, $newHeight, $scale)
        }
        return $scaledBufferedImageArray
        return $null
    }
    [object] createBufferedImage2_3($bufferedImageArray, $percent, $scale) {
        $size = $bufferedImageArray.Length
        $scaledBufferedImageArray = [object[]]::new($size)
        $bufferedImage = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $bufferedImage = $bufferedImageArray[$index]
            $newWidth = [JR]::d2i(([JR]::f32([JR]::f32($bufferedImage.getWidth_0()) * $percent)))
            $newHeight = [JR]::d2i(([JR]::f32([JR]::f32($bufferedImage.getHeight_0()) * $percent)))
            $scaledBufferedImageArray[$index] = $this.createBufferedImage_4($bufferedImage, $newWidth, $newHeight, $scale)
        }
        return $scaledBufferedImageArray
        return $null
    }
    [object] createBufferedImage3_4($bufferedImageArray, $width, $height, $scale) {
        $size = $bufferedImageArray.Length
        $scaledBufferedImageArray = [object[]]::new($size)
        $index = 0
        for (; ($index -lt $size); $index++) {
            $scaledBufferedImageArray[$index] = $this.createBufferedImage_4($bufferedImageArray[$index], $width, $height, $scale)
        }
        return $scaledBufferedImageArray
        return $null
    }
    [object] createBufferedImageForSave_3($bufferedImage, $newWidth, $newHeight) {
        return $this.createBufferedImage_4($bufferedImage, $newWidth, $newHeight, $true)
        return $null
    }
    [object] createBufferedImage_4($bufferedImage, $newWidth, $newHeight, $scale) {
        return $this.createBufferedImageAllowTranslate_5($bufferedImage, $newWidth, $newHeight, $scale, $false)
        return $null
    }
    [object] createBufferedImageAllowTranslate_5($bufferedImage, $newWidth, $newHeight, $scale, $allowTranslate) {
        $width = [double]($bufferedImage.getWidth_0())
        $height = [double]($bufferedImage.getHeight_0())
        $d_newWidth = [double]($newWidth)
        $d_newHeight = [double]($newHeight)
        $widthRatio = ($d_newWidth / $width)
        $heightRatio = ($d_newHeight / $height)
        $ratioX = 1.0
        $ratioY = 1.0
        if ($scale) {
            $ratioX = $widthRatio
            $ratioY = $heightRatio
        }
        $affineTransform = [AffineTransform]::getScaleInstance_2($ratioX, $ratioY)
        if (((-not $scale) -and $allowTranslate)) {
            $dx = ((([double]($newWidth) - $width)) / 2.0)
            $dy = ((([double]($newHeight) - $height)) / 2.0)
            $affineTransform.translate_2($dx, $dy)
        }
        $newBufferedImage = [BufferedImage]::new().jinit_BufferedImage_3($newWidth, $newHeight, [BufferedImage]::TYPE_INT_ARGB_PRE)
        $graphics = $newBufferedImage.createGraphics_0()
        $graphics.drawRenderedImage_2($bufferedImage, $affineTransform)
        return $newBufferedImage
        return $null
    }
    [object] createBufferedImageWithLargerCanvas_3($bufferedImage, $newWidth, $newHeight) {
        $width = [double]($bufferedImage.getWidth_0())
        $height = [double]($bufferedImage.getHeight_0())
        $d_newWidth = [double]($newWidth)
        $d_newHeight = [double]($newHeight)
        $widthRatio = ($d_newWidth / $width)
        $heightRatio = ($d_newHeight / $height)
        $dx2 = [JR]::d2i((([double]($newWidth) - $width)))
        $dy2 = [JR]::d2i((([double]($newHeight) - $height)))
        $dx = [JR]::idiv($dx2, 2)
        $dy = [JR]::idiv($dy2, 2)
        $dx4 = [JR]::idiv($dx2, 4)
        $dy4 = [JR]::idiv($dy2, 4)
        $newBufferedImage = [BufferedImage]::new().jinit_BufferedImage_3($newWidth, $newHeight, [BufferedImage]::TYPE_INT_ARGB_PRE)
        $graphics = $newBufferedImage.createGraphics_0()
        $graphics.drawImage_4($bufferedImage, $dx4, $dy4, $null)
        return $newBufferedImage
        return $null
    }
    [object] convertToBufferedImage_1($toolkitImage) {
        if (([JR]::isNull($toolkitImage))) {
            return $null
        }
        $bufferedImage = [BufferedImage]::new().jinit_BufferedImage_3($toolkitImage.getWidth_1($null), $toolkitImage.getHeight_1($null), [BufferedImage]::TYPE_INT_ARGB)
        $g2d = $bufferedImage.createGraphics_0()
        $g2d.drawImage_4($toolkitImage, 0, 0, $null)
        $g2d.dispose_0()
        return $bufferedImage
        return $null
    }
    [object] getBufferedImage_1($image) {
        $bufferedImage = $null
        if ($image.isMutable_0()) {
            $j2seImage = $image
            $bufferedImage = $j2seImage.getImage_0()
        } else {
            $j2seImage = $image
            $bufferedImage = $j2seImage.getImage_0()
        }
        return $bufferedImage
        return $null
    }
    [object] toString_1($bufferedImage) {
        $commonLabels = [CommonLabels]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1(' BufferedImage -')
        $stringBuffer.append_1($commonLabels.WIDTH_LABEL)
        $stringBuffer.appendint_1($bufferedImage.getWidth_0())
        $stringBuffer.append_1($commonLabels.HEIGHT_LABEL)
        $stringBuffer.appendint_1($bufferedImage.getHeight_0())
        $stringBuffer.append_1(' Type: ')
        $stringBuffer.appendint_1($bufferedImage.getType_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


