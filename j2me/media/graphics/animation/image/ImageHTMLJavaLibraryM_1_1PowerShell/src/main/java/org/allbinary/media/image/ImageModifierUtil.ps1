# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageModifierUtil : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $resourceCallbackStrings = $null
    [object] $alphaArray = $null

    [void] initFields_ImageModifierUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.resourceCallbackStrings = [ResourceCallbackStrings]::getInstance_0()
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
        $canvas = $canvasImage.canvas_0()
        $canvas.clear_0()
        $canvas.setAlpha_1($alpha)
        $canvas.drawImage_3($originalPlaynImage, 0, 0)
    }
    [void] setAlpha3_2($image, $alpha) {
        $alphaF = $alpha
        $alphaFloat = [JR]::f32($alphaF / 255.0)
        $htmlImage = $image
        $canvasImage = $htmlImage.getImage_0()
        $canvas = $canvasImage.canvas_0()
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
                $callback = [ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1]::new().jinit_ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1_5($image, $imageArray, $index, $image3, $this)
                $image3.addCallback_1($callback)
            }
        } else {
            $this.logUtil.putF_3(($this.resourceCallbackStrings.NULL + [JR]::str($image.isMutable_0())), $this, $this.resourceCallbackStrings.HANDLE_IMAGE)
        }
    }
    [void] copy_4($imageArray, $index, $image, $image3) {
        try {
            $image2 = [Image]::createImage_2($image3.width_0(), $image3.height_0())
            $graphics = $image2.getGraphics_0()
            $graphics.drawImage_4($image, 0, 0, [Anchor]::TOP_LEFT)
            $imageArray[$index] = $image2
        } catch {
            $jcaughtN80612 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80612, [Exception])) {
                $e = $jcaughtN80612
            $this.logUtil.putF_3(($this.commonStrings.EXCEPTION_LABEL + $this.resourceCallbackStrings.DONE), $this, $this.resourceCallbackStrings.HANDLE_IMAGE)
            } else {
                throw $jcaughtN80612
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

class ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1 : Callback {
    [object] $image = $null
    [object] $imageArray = $null
    [object] $index = 0
    [object] $image3 = $null
    [object] $jouter = $null

    [void] initFields_ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1() {
    }
        [object] jinit_ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1_5($image_l, $imageArray_l, $index_l, $image3_l, $jouter_l) {
            $this.jinit_Callback_0()
            $this.initFields_ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1()
            $this.image = $image_l
            $this.imageArray = $imageArray_l
            $this.index = $index_l
            $this.image3 = $image3_l
            $this.jouter = $jouter_l
            return $this
        }
        [void] onSuccess_1($resource) {
            $logUtil = [LogUtil]::getInstance_0()
            $logUtil.putF_3(($this.jouter.resourceCallbackStrings.DONE + $this.image.getName_0()), $this, $this.jouter.resourceCallbackStrings.HANDLE_IMAGE)
            $this.jouter.copy_4($this.imageArray, $this.index, $this.image, $this.image3)
        }
        [void] onFailure_1($e) {
            $logUtil = [LogUtil]::getInstance_0()
            $logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.jouter.commonStrings.EXCEPTION_LABEL).append_1($this.jouter.resourceCallbackStrings.ERROR).append_1($this.image.getName_0()).toString_0(), $this, $this.jouter.resourceCallbackStrings.HANDLE_IMAGE)
        }
}


