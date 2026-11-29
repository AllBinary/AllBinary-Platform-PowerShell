# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageSwtRotationUtil : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $imageUtil = $null
    [object] $gameFeatureFactory = $null
    [object] $features = $null
    [object] $NO_COPY = $null
    static [object] $instance = $null

    static ImageSwtRotationUtil() {
        [ImageSwtRotationUtil]::instance = [ImageSwtRotationUtil]::new().jinit_ImageSwtRotationUtil_0()
    }

    [void] initFields_ImageSwtRotationUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.imageUtil = [ImageUtil]::getInstance_0()
        $this.gameFeatureFactory = [GameFeatureFactory]::getInstance_0()
        $this.features = [Features]::getInstance_0()
        $this.NO_COPY = 'SWT should not copy images after initial loading as the alpha is not honored'
    }
    static [object] getInstance_0() {
        return [ImageSwtRotationUtil]::instance
        return $null
    }
    [object] jinit_ImageSwtRotationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageSwtRotationUtil()
        return $this
    }
    [object] getRotatedImage_2($bufferedImage, $totalAngle) {
        if ((-not $this.features.isFeature_1($this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))) {
            $this.logUtil.putF_3($this.NO_COPY, $this, $this.commonStrings.CONSTRUCTOR)
            return $bufferedImage
        }
        return $bufferedImage
        return $null
    }
    [object] getRotatedImage2_4($bufferedImage, $newBufferedImage, $gc, $angle) {
        if ((-not $this.features.isFeature_1($this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))) {
            $this.logUtil.putF_3($this.NO_COPY, $this, $this.commonStrings.CONSTRUCTOR)
            return $bufferedImage
        }
        return $bufferedImage
        return $null
    }
    [object] rotateImage_4($originalSwtImage, $newSwtImage, $gc, $totalAngle) {
        return $this.getRotatedImage2_4($originalSwtImage, $newSwtImage, $gc, $totalAngle)
        return $null
    }
    [object] getRotatedImageSWT_4($bufferedImage, $newSwtImage, $gc, $totalAngle) {
        return $this.getRotatedImage2_4($bufferedImage, $newSwtImage, $gc, $totalAngle)
        return $null
    }
    [object] getRotatedImages_3($bufferedImage, $numberOfFrames, $totalAngle) {
        $bufferedImageArray = [object[]]::new($numberOfFrames)
        $angle = 0
        $size = $bufferedImageArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $angle = [JR]::imul(([JR]::idiv($totalAngle, $size)), $index)
            $bufferedImageArray[$index] = $this.getRotatedImage_2($bufferedImage, $angle)
        }
        return $bufferedImageArray
        return $null
    }
    [object] createSpriteImage_1($bufferedImageArray) {
        $columns = 9
        $rows = 0
        $size = $bufferedImageArray.Length
        if (($size -lt $columns)) {
            $columns = $size
        }
        $rows = ([JR]::idiv($size, $columns))
        if ((($size % $columns) -ne 0)) {
            $rows++
        }
        $firstBufferedImage = $bufferedImageArray[0]
        $imageData = $firstBufferedImage.getImageData_0()
        $bufferedImage = $this.imageUtil.create_2([JR]::imul($imageData.width, $columns), [JR]::imul($imageData.height, $rows))
        $gc = [JGC]::new().jinit_JGC_1($bufferedImage)
        $gc.setAntialias_1([SWT]::ON)
        $gc.setInterpolation_1([SWT]::HIGH)
        $columnIndex = 0
        $rowIndex = 0
        $nextBufferedImage = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            if ((([JR]::idiv($index, 9) -ne 0) -and (($index % 9) -eq 0))) {
                $rowIndex++
                $columnIndex = 0
            }
            $nextBufferedImage = $bufferedImageArray[$index]
            $imageData = $nextBufferedImage.getImageData_0()
            $gc.drawImage_9($bufferedImage, 0, 0, $bufferedImage.getBounds_0().width, $bufferedImage.getBounds_0().height, [JR]::imul($imageData.width, $columnIndex), [JR]::imul($imageData.height, $rowIndex), $imageData.width, $imageData.height)
            $columnIndex++
        }
        $gc.dispose_0()
        return $bufferedImage
        return $null
    }
}


