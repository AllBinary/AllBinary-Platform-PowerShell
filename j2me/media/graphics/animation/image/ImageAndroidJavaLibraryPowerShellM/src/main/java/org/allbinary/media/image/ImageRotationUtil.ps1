# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageRotationUtil : JObject {
    [object] $matrix = $null
    [object] $anchor = 0
    static [object] $instance = $null

    static ImageRotationUtil() {
        [ImageRotationUtil]::instance = [ImageRotationUtil]::new().jinit_ImageRotationUtil_0()
    }

    [void] initFields_ImageRotationUtil() {
        $this.matrix = [Matrix]::new().jinit_Matrix_0()
        $this.anchor = [Anchor]::TOP_LEFT
    }
    static [object] getInstance_0() {
        return [ImageRotationUtil]::instance
        return $null
    }
    [object] jinit_ImageRotationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageRotationUtil()
        return $this
    }
    [object] createRotatedImage_2($originalImage, $rotationInDegrees) {
        $image = [ImageCreationUtil]::getInstance_0().createImageWH_2($originalImage.getWidth_0(), $originalImage.getHeight_0())
        if ($image.isMutable_0()) {
            $bitmap = ($image).getBitmap_0()
            $width = $bitmap.getWidth_0()
            $height = $bitmap.getHeight_0()
            $this.matrix.setRotate_3([JR]::f32($rotationInDegrees), [JR]::f32((([int]$width -shr 1))), [JR]::f32((([int]$height -shr 1))))
            $canvas = ($image).getCanvas_0()
            $canvas.concat_1($this.matrix)
            $image.getGraphics_0().drawImage_4($originalImage, 0, 0, $this.anchor)
            return $image
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Not Mutable'))
        }
        return $null
    }
}


