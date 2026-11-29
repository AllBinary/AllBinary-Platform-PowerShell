# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageScaleUtil : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $anchor = 0
    [object] $imageBasicArrayList = $null
    [object] $scaledImageBasicArrayList = $null
    [object] $scaleXBasicArrayList = $null
    [object] $scaleYBasicArrayList = $null
    static [object] $instance = $null

    static ImageScaleUtil() {
        [ImageScaleUtil]::instance = [ImageScaleUtil]::new().jinit_ImageScaleUtil_0()
    }

    [void] initFields_ImageScaleUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.anchor = [Anchor]::TOP_LEFT
        $this.imageBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.scaledImageBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.scaleXBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.scaleYBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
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
        $scaleX = [JR]::f32($scaleNominatorX / $scaleDenominatorX)
        $scaleY = [JR]::f32($scaleNominatorY / $scaleDenominatorY)
        return $this.createImage_5($imageCache, $originalImage, $scaleX, $scaleY, $cached)
        return $null
    }
    [object] createImage_5($imageCache, $originalImage, $scaleX, $scaleY, $cached) {
        $originalAndroidImage = $originalImage
        $originalBitmap = $originalAndroidImage.getBitmap_0()
        $width = [JR]::d2i(([JR]::f32([JR]::f32($originalBitmap.getWidth_0()) * $scaleX)))
        $height = [JR]::d2i(([JR]::f32([JR]::f32($originalBitmap.getHeight_0()) * $scaleY)))
        $index = $this.imageBasicArrayList.indexOf_1($originalImage)
        $alreadyAvailable = $false
        if (($index -ge 0)) {
            $scaleX2Float = $this.scaleXBasicArrayList.get_1($index)
            $scaleX2 = $scaleX2Float.floatValue_0()
            $scaleY2Float = $this.scaleYBasicArrayList.get_1($index)
            $scaleY2 = $scaleY2Float.floatValue_0()
            if ((($scaleX2 -eq $scaleX) -and ($scaleY2 -eq $scaleY))) {
                $alreadyAvailable = $true
            }
        }
        if ($alreadyAvailable) {
            return $this.scaledImageBasicArrayList.get_1($index)
        } else {
            $scaledImage = $this.getScaledImage_7($imageCache, $originalImage, $scaleX, $scaleY, $width, $height, $cached)
            $this.imageBasicArrayList.add_1($originalImage)
            $this.scaledImageBasicArrayList.add_1($scaledImage)
            $this.scaleXBasicArrayList.add_1($scaleX)
            $this.scaleYBasicArrayList.add_1($scaleY)
            return $scaledImage
        }
        return $null
    }
    [object] getScaledImage_7($imageCache, $originalImage, $scaleX, $scaleY, $width, $height, $cached) {
        $image = [NullImage]::NULL_IMAGE
        if ($cached) {
            $image = $imageCache.get_3([JR]::getClass($this).getName_0(), $width, $height)
        } else {
            $image = $imageCache.get_3($this.commonStrings.CREATE_IMAGE, $width, $height)
        }
        if ($image.isMutable_0()) {
            $matrix = [Matrix]::new().jinit_Matrix_0()
            $this.scale_4($image, $matrix, $scaleX, $scaleY)
            $image.getGraphics_0().drawImage_4($originalImage, 0, 0, $this.anchor)
            return $image
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Not Mutable'))
        }
        return $null
    }
    [void] scale_4($image, $matrix, $scaleX, $scaleY) {
        $matrix.setScale_2($scaleX, $scaleY)
        $canvas = ($image).getCanvas_0()
        $canvas.concat_1($matrix)
    }
}


