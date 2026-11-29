# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageModifierUtil : JObject {
    [object] $paint = $null

    [void] initFields_ImageModifierUtil() {
        $this.paint = [Paint]::new().jinit_Paint_1([Paint]::ANTI_ALIAS_FLAG)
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
        $this.paint.setColorFilter_1([PorterDuffColorFilter]::new().jinit_PorterDuffColorFilter_2($basicColor.intValue_0(), [PorterDuff]::Mode.SRC_IN))
    }
    [void] changeColor_4($unusedOriginalImage, $image, $imageIndex, $basicColor) {
        $this.paint.setColorFilter_1([PorterDuffColorFilter]::new().jinit_PorterDuffColorFilter_2($basicColor.intValue_0(), [PorterDuff]::Mode.SRC_IN))
    }
    [void] setAlpha_4($originalImage, $image, $imageIndex, $alphaInt) {
        if (($alphaInt -ne $this.paint.getAlpha_0())) {
            $this.paint.setAlpha_1($alphaInt)
        }
    }
    [object] getImageArray_1($originalImageArray) {
        return $originalImageArray
        return $null
    }
    [void] handleImage_3($imageArray, $index, $image) {
    }
    [void] reset_0() {
    }
}


