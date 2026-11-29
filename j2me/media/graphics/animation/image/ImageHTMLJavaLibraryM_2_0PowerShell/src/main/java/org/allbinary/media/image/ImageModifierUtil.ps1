# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageModifierUtil : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $resourceCallbackStrings = $null
    [object] $playnUtil = $null
    [object] $alphaArray = $null

    [void] initFields_ImageModifierUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.resourceCallbackStrings = [ResourceCallbackStrings]::getInstance_0()
        $this.playnUtil = [HTMLPlaynUtil]::getInstance_0()
    }

    [object] jinit_ImageModifierUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageModifierUtil()
        return $this
    }
    static [object] getInstanceOrCreate_0() {
        return [ImageModifierUtil]::new().jinit_ImageModifierUtil_0()
        return $null
    }
    [void] setColor_4($unusedOriginalImage, $image, $imageIndex, $basicColor) {
    }
    [void] changeColor_4($unusedOriginalImage, $image, $imageIndex, $basicColor) {
    }
    [void] setAlpha_4($originalImage, $image, $imageIndex, $alpha) {
        $alphaF = [JR]::f32($alpha)
        $alphaFloat = [JR]::f32($alphaF / 255.0)
        $this.setAlphaF_4($originalImage, $image, $imageIndex, $alphaFloat)
    }
    [void] setAlphaF_4($originalImage, $image, $imageIndex, $alpha) {
        if ($this.alphaArray[$imageIndex]) {
            $this.alphaArray[$imageIndex] = $false
            $this.setAlpha2_4($originalImage, $image, $imageIndex, $alpha)
        }
    }
    [void] setAlpha2_4($originalImage, $image, $imageIndex, $alpha) {
        $htmlImage = $image
        $canvasImage = $htmlImage.getImage_0()
        $originalPlaynImage = ($originalImage).getImage_0()
        $canvas = $this.playnUtil.getCanvas_1($canvasImage)
        $canvas.clear_0()
        $canvas.setAlpha_1($alpha)
        $canvas.draw_3($originalPlaynImage, 0, 0)
    }
    [void] setAlpha3_2($image, $alpha) {
        $alphaF = $alpha
        $alphaFloat = [JR]::f32($alphaF / 255.0)
        $htmlImage = $image
        $canvasImage = $htmlImage.getImage_0()
        $canvas = $this.playnUtil.getCanvas_1($canvasImage)
        $canvas.setAlpha_1($alphaFloat)
    }
    [object] getImageArray_1($originalImageArray) {
        $size = $originalImageArray.Length
        $this.alphaArray = [bool[]]::new($size)
        $imageArray = [object[]]::new($size)
        $index = 0
        for (; ($index -lt $size); $index++) {
            $imageArray[$index] = $originalImageArray[$index]
            $this.handleImage_3($imageArray, $index, $originalImageArray[$index])
        }
        return $imageArray
        return $null
    }
    [void] handleImage_3($imageArray, $index, $image) {
        $image3 = ($image).getImage_0()
        if ((-not [JR]::isNull($image3))) {
            if ((($image3.isReady_0() -or (($image3.width_0() + $image3.height_0()) -le 0)) -or ([JR]::eq($image.getName_0(), $this.resourceCallbackStrings.FROM_DATA)))) {
                $this.copy_4($imageArray, $index, $image, $image3)
            } else {
                $callback = [ImageModifierUtil_ImageCopyCallback]::new().jinit_ImageModifierUtil_ImageCopyCallback_5($this, $imageArray, $index, $image, $image3)
                $image3.addCallback_1($callback)
            }
        } else {
            $this.logUtil.putF_3(($this.resourceCallbackStrings.NULL + [JR]::str($image.isMutable_0())), $this, $this.resourceCallbackStrings.HANDLE_IMAGE)
        }
    }
    [void] copy_4($imageArray, $index, $image, $image3) {
        try {
            $image2 = [Image]::createImageWH_2([JR]::d2i($image3.width_0()), [JR]::d2i($image3.height_0()))
            $graphics = $image2.getGraphics_0()
            $graphics.drawImage_4($image, 0, 0, [Anchor]::TOP_LEFT)
            $imageArray[$index] = $image2
        } catch {
            $jcaughtN81836 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81836, [Exception])) {
                $e = $jcaughtN81836
            $this.logUtil.putF_3(($this.commonStrings.EXCEPTION_LABEL + $this.resourceCallbackStrings.DONE), $this, $this.resourceCallbackStrings.HANDLE_IMAGE)
            } else {
                throw $jcaughtN81836
            }
        }
    }
    [void] reset_0() {
        $size = $this.alphaArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.alphaArray[$index] = $true
        }
    }
}

class ImageModifierUtil_ImageCopyCallback : JObject {
    static [string] $jinterfaces = ' Callback '
    [object] $imageModifierUtil = $null
    [object] $imageArray = $null
    [object] $index = 0
    [object] $image = $null
    [object] $image3 = $null

    [void] initFields_ImageModifierUtil_ImageCopyCallback() {
    }
        [object] jinit_ImageModifierUtil_ImageCopyCallback_5($imageModifierUtil_l, $imageArray_l, $index_l, $image_l, $image3_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageModifierUtil_ImageCopyCallback()
            $this.imageModifierUtil = $imageModifierUtil_l
            $this.imageArray = $imageArray_l
            $this.index = $index_l
            $this.image = $image_l
            $this.image3 = $image3_l
            return $this
        }
        [void] onSuccess_1($resource) {
            $logUtil = [LogUtil]::getInstance_0()
            $resourceCallbackStrings = $this.imageModifierUtil.resourceCallbackStrings
            $logUtil.putF_3(($resourceCallbackStrings.DONE + $this.image.getName_0()), $this, $resourceCallbackStrings.HANDLE_IMAGE)
            $this.imageModifierUtil.copy_4($this.imageArray, $this.index, $this.image, $this.image3)
        }
        [void] onFailure_1($e) {
            $logUtil = [LogUtil]::getInstance_0()
            $resourceCallbackStrings = $this.imageModifierUtil.resourceCallbackStrings
            $logUtil.put_4([StringMaker]::new().jinit_StringMaker_0().append_1($this.imageModifierUtil.commonStrings.EXCEPTION_LABEL).append_1($resourceCallbackStrings.ERROR).append_1($this.image.getName_0()).toString_0(), $this, $resourceCallbackStrings.HANDLE_IMAGE, $e)
        }
}


