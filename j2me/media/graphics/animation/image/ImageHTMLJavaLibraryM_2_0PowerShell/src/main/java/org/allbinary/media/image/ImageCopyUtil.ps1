# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageCopyUtil : JObject {
    [object] $logUtil = $null
    [object] $imageCreationUtil = $null
    [object] $anchor = 0
    static [object] $instance = $null

    static ImageCopyUtil() {
        [ImageCopyUtil]::instance = [ImageCopyUtil]::new().jinit_ImageCopyUtil_0()
    }

    [void] initFields_ImageCopyUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.imageCreationUtil = [ImageCreationUtil]::getInstance_0()
        $this.anchor = [Anchor]::TOP_LEFT
    }
    static [object] getInstance_0() {
        return [ImageCopyUtil]::instance
        return $null
    }
    [object] jinit_ImageCopyUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageCopyUtil()
        return $this
    }
    [object] createImageForRotation_1($originalImage) {
        return $this.createImage_1($originalImage)
        return $null
    }
    [object] createImage_1($originalImage) {
        $image = $this.imageCreationUtil.createImageWH_2($originalImage.getWidth_0(), $originalImage.getHeight_0())
        if ($image.isMutable_0()) {
            $image.getGraphics_0().drawImage_4($originalImage, 0, 0, $this.anchor)
            return $image
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Not Mutable'))
        }
        return $null
    }
    [object] createImageScale_3($originalImage, $canvasScale, $resize) {
        $newWidth = [JR]::d2i(([JR]::f32([JR]::f32($originalImage.getWidth_0()) * $canvasScale)))
        $newHeight = [JR]::d2i(([JR]::f32([JR]::f32($originalImage.getHeight_0()) * $canvasScale)))
        if ($resize) {
            if (($newWidth -lt $newHeight)) {
                $newWidth = $newHeight
            }
            if (($newHeight -lt $newWidth)) {
                $newHeight = $newWidth
            }
        }
        $image = $this.imageCreationUtil.createImageWH_2($newWidth, $newHeight)
        if ($image.isMutable_0()) {
            $halfWidthDelta = [JR]::idiv(([JR]::i32($newWidth - $originalImage.getWidth_0())), 2)
            $halfHeightDelta = [JR]::idiv(([JR]::i32($newHeight - $originalImage.getHeight_0())), 2)
            $graphics = $image.getGraphics_0()
            $graphics.drawImage_4($originalImage, $halfWidthDelta, $halfHeightDelta, $this.anchor)
            return $image
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Not Mutable'))
        }
        return $null
    }
}


