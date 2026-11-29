# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageScaleUtil : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $imageCopyUtil = $null
    [object] $gameFeatureFactory = $null
    [object] $features = $null
    [object] $NO_COPY = $null
    static [object] $instance = $null

    static ImageScaleUtil() {
        [ImageScaleUtil]::instance = [ImageScaleUtil]::new().jinit_ImageScaleUtil_0()
    }

    [void] initFields_ImageScaleUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.imageCopyUtil = [ImageCopyUtil]::getInstance_0()
        $this.gameFeatureFactory = [GameFeatureFactory]::getInstance_0()
        $this.features = [Features]::getInstance_0()
        $this.NO_COPY = 'SWT should not copy images after initial loading as the alpha is not honored'
    }
    static [object] getInstance_0() {
        return [ImageScaleUtil]::instance
        return $null
    }
    [object] jinit_ImageScaleUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageScaleUtil()
        return $this
    }
    [object] createImage2_7($imageCache, $originalImage, $scaleNominatorX, $scaleDenominatorX, $scaleNominatorY, $scaleDenominatorY, $cached) {
        return $this.createImage3_8($imageCache, $originalImage, $scaleNominatorX, $scaleDenominatorX, $scaleNominatorY, $scaleDenominatorY, $cached, $true)
        return $null
    }
    [object] createImage3_8($imageCache, $originalImage, $scaleNominatorX, $scaleDenominatorX, $scaleNominatorY, $scaleDenominatorY, $cached, $mutable) {
        if ((-not $this.features.isFeature_1($this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))) {
            $this.logUtil.putF_3($this.NO_COPY, $this, $this.commonStrings.CONSTRUCTOR)
            return $originalImage
        }
        $width = $originalImage.getWidth_0()
        $height = $originalImage.getHeight_0()
        $scaleX = [JR]::f32($scaleNominatorX / $scaleDenominatorX)
        $scaleY = [JR]::f32($scaleNominatorY / $scaleDenominatorY)
        $scaledImage = $this.imageCopyUtil.createImageWH_4($originalImage, [JR]::d2i(([JR]::f32($scaleX * [JR]::f32($width)))), [JR]::d2i(([JR]::f32($scaleY * [JR]::f32($height)))), $mutable)
        return $scaledImage
        return $null
    }
    [void] scale2_8($originalImage, $originalImageArray, $ximageToShowArray, $unused, $scaleX, $scaleY, $maxScaleX, $maxScaleY) {
        $this.scale_9($originalImage, $originalImageArray, $ximageToShowArray, $unused, $scaleX, $scaleY, $maxScaleX, $maxScaleY, $true)
    }
    [void] scale_9($originalImage, $originalImageArray, $ximageToShowArray, $unused, $scaleX, $scaleY, $maxScaleX, $maxScaleY, $mutable) {
        $width = $originalImage.getWidth_0()
        $height = $originalImage.getHeight_0()
        $scaledImage = $this.imageCopyUtil.createImageWH_4($originalImage, [JR]::d2i(([JR]::f32($scaleX * [JR]::f32($width)))), [JR]::d2i(([JR]::f32($scaleY * [JR]::f32($height)))), $mutable)
        $originalImageArray[0] = $scaledImage
    }
}


