# Generated Code Do Not Modify
# package org.allbinary.media.image

class AndroidImageUtil : JObject {
    static [object] $instance = $null

    static AndroidImageUtil() {
        [AndroidImageUtil]::instance = [AndroidImageUtil]::new().jinit_AndroidImageUtil_0()
    }

    [void] initFields_AndroidImageUtil() {
    }

    [object] jinit_AndroidImageUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_AndroidImageUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [AndroidImageUtil]::instance
        return $null
    }
    [void] paintBitmap_3($bitmap, $originalBitmap, $paint) {
        $bitmap.eraseColor_1([Color]::TRANSPARENT)
        $canvas = [Canvas]::new().jinit_Canvas_0()
        $canvas.setBitmap_1($bitmap)
        $canvas.drawBitmap_4($originalBitmap, [JR]::f32(0.0), [JR]::f32(0.0), $paint)
    }
    [void] paint_3($image, $originalImage, $paint) {
        $androidImage = $image
        $androidImage.getBitmap_0().eraseColor_1([Color]::TRANSPARENT)
        $canvas = $androidImage.getCanvas_0()
        $originalAndroidImage = $originalImage
        $canvas.drawBitmap_4($originalAndroidImage.getBitmap_0(), [JR]::f32(0.0), [JR]::f32(0.0), $paint)
    }
    [void] rotate_4($image, $originalImage, $matrix, $paint) {
        $androidImage = $image
        $androidImage.getBitmap_0().eraseColor_1([Color]::TRANSPARENT)
        $canvas = $androidImage.getCanvas_0()
        $canvas.concat_1($matrix)
        $originalAndroidImage = $originalImage
        $canvas.drawBitmap_4($originalAndroidImage.getBitmap_0(), [JR]::f32(0.0), [JR]::f32(0.0), $paint)
    }
}


