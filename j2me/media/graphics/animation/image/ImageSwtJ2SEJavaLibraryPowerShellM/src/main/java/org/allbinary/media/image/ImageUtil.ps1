# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageUtil : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $commonSeps = $null
    [object] $IIOIMAGE_POOL_NAME = $null
    [object] $CREATE_BUFFERED_IMAGE = $null
    static [object] $instance = $null

    static ImageUtil() {
        [ImageUtil]::instance = [ImageUtil]::new().jinit_ImageUtil_0()
    }

    [void] initFields_ImageUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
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
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        } catch {
            $jcaughtN90548 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN90548, [Exception])) {
                $e = $jcaughtN90548
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CONSTRUCTOR, $e)
            } else {
                throw $jcaughtN90548
            }
        }
        return $this
    }
    [object] create_2($width, $height) {
        $display = [BareMain]::shell.getDisplay_0()
        return [Image]::new().jinit_Image_3($display, $width, $height)
        return $null
    }
    [object] createBufferedImage_3($bufferedImageArray, $percent, $scale) {
        $size = $bufferedImageArray.Length
        $scaledBufferedImageArray = [object[]]::new($size)
        $bufferedImage = $null
        $imageData = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $bufferedImage = $bufferedImageArray[$index]
            $imageData = $bufferedImage.getImageData_0()
            $newWidth = ([JR]::idiv([JR]::imul($imageData.width, $percent), 100))
            $newHeight = ([JR]::idiv([JR]::imul($imageData.height, $percent), 100))
            $scaledBufferedImageArray[$index] = $this.createBufferedImage5_4($bufferedImage, $newWidth, $newHeight, $scale)
        }
        return $scaledBufferedImageArray
        return $null
    }
    [object] createBufferedImage2_3($bufferedImageArray, $percent, $scale) {
        $size = $bufferedImageArray.Length
        $scaledBufferedImageArray = [object[]]::new($size)
        $bufferedImage = $null
        $imageData = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $bufferedImage = $bufferedImageArray[$index]
            $imageData = $bufferedImage.getImageData_0()
            $newWidth = [JR]::d2i(([JR]::f32([JR]::f32($imageData.width) * $percent)))
            $newHeight = [JR]::d2i(([JR]::f32([JR]::f32($imageData.height) * $percent)))
            $scaledBufferedImageArray[$index] = $this.createBufferedImage5_4($bufferedImage, $newWidth, $newHeight, $scale)
        }
        return $scaledBufferedImageArray
        return $null
    }
    [object] createBufferedImage3_4($bufferedImageArray, $width, $height, $scale) {
        $size = $bufferedImageArray.Length
        $scaledBufferedImageArray = [object[]]::new($size)
        $index = 0
        for (; ($index -lt $size); $index++) {
            $scaledBufferedImageArray[$index] = $this.createBufferedImage5_4($bufferedImageArray[$index], $width, $height, $scale)
        }
        return $scaledBufferedImageArray
        return $null
    }
    [object] createBufferedImage4_3($bufferedImage, $newWidth, $newHeight) {
        return $this.createBufferedImage5_4($bufferedImage, $newWidth, $newHeight, $true)
        return $null
    }
    [object] createBufferedImage5_4($bufferedImage, $newWidth, $newHeight, $scale) {
        return $this.createBufferedImage6_5($bufferedImage, $newWidth, $newHeight, $scale, $false)
        return $null
    }
    [object] createBufferedImage6_5($bufferedImage, $newWidth, $newHeight, $scale, $allowTranslate) {
        $imageData = $bufferedImage.getImageData_0()
        $width = [JR]::f32($imageData.width)
        $height = [JR]::f32($imageData.height)
        $d_newWidth = [JR]::f32($newWidth)
        $d_newHeight = [JR]::f32($newHeight)
        $widthRatio = [JR]::f32($d_newWidth / $width)
        $heightRatio = [JR]::f32($d_newHeight / $height)
        $ratioX = [JR]::f32(1.0)
        $ratioY = [JR]::f32(1.0)
        if ($scale) {
            $ratioX = $widthRatio
            $ratioY = $heightRatio
        }
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().appendfloat_1($width).append_1($this.commonSeps.FORWARD_SLASH).appendfloat_1($height).append_1($this.commonSeps.COLON).appendint_1($newWidth).append_1($this.commonSeps.FORWARD_SLASH).appendint_1($newHeight).append_1($this.commonSeps.COLON).appendfloat_1($widthRatio).append_1($this.commonSeps.FORWARD_SLASH).appendfloat_1($heightRatio).toString_0(), $this, $this.CREATE_BUFFERED_IMAGE)
        $dx = 0.0
        $dy = 0.0
        if (((-not $scale) -and $allowTranslate)) {
            $dx = [JR]::f32(([JR]::f32([JR]::f32($newWidth) - $width)) / 2.0)
            $dy = [JR]::f32(([JR]::f32([JR]::f32($newHeight) - $height)) / 2.0)
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Translate dx: ').appendfloat_1($dx).append_1(' dy: ').appendfloat_1($dy).toString_0(), $this, $this.CREATE_BUFFERED_IMAGE)
        }
        $newBufferedImage = [Image]::new().jinit_Image_3([BareMain]::shell.getDisplay_0(), $newWidth, $newHeight)
        $gc = [JGC]::new().jinit_JGC_1($newBufferedImage)
        $affineTransform = [Transform]::new().jinit_Transform_1($gc.getDevice_0())
        $affineTransform.scale_2($ratioX, $ratioY)
        $affineTransform.translate_2($dx, $dy)
        $gc.setTransform_1($affineTransform)
        $gc.setAntialias_1([SWT]::ON)
        $gc.setInterpolation_1([SWT]::HIGH)
        $gc.drawImage_9($bufferedImage, 0, 0, $bufferedImage.getBounds_0().width, $bufferedImage.getBounds_0().height, 0, 0, $newWidth, $newHeight)
        $gc.dispose_0()
        return $newBufferedImage
        return $null
    }
    [object] drawTransformedImage_6($image, $parent, $dx, $dy, $width, $height) {
        $imageCanvas = [Canvas]::new().jinit_Canvas_2($parent, [SWT]::NONE_4)
        $imageCanvas.addPaintListener_1([ImageUtil_ImageUtil_Anon_drawTransformedImage_1]::new().jinit_ImageUtil_ImageUtil_Anon_drawTransformedImage_1_5($dx, $dy, $image, $width, $height))
        return $imageCanvas
        return $null
    }
    [object] toString_1($bufferedImage) {
        $commonLabels = [CommonLabels]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $imageData = $bufferedImage.getImageData_0()
        $stringBuffer.append_1(' org.eclipse.swt.graphics.Image: ')
        $stringBuffer.append_1($commonLabels.WIDTH_LABEL)
        $stringBuffer.appendint_1($imageData.width)
        $stringBuffer.append_1($commonLabels.HEIGHT_LABEL)
        $stringBuffer.appendint_1($imageData.height)
        $stringBuffer.append_1(' Type: ')
        $stringBuffer.appendint_1($imageData.type)
        return $stringBuffer.toString_0()
        return $null
    }
}

class ImageUtil_ImageUtil_Anon_drawTransformedImage_1 : PaintListener {
    [object] $dx = 0
    [object] $dy = 0
    [object] $image = $null
    [object] $width = 0
    [object] $height = 0

    [void] initFields_ImageUtil_ImageUtil_Anon_drawTransformedImage_1() {
    }
        [object] jinit_ImageUtil_ImageUtil_Anon_drawTransformedImage_1_5($dx_l, $dy_l, $image_l, $width_l, $height_l) {
            $this.jinit_PaintListener_0()
            $this.initFields_ImageUtil_ImageUtil_Anon_drawTransformedImage_1()
            $this.dx = $dx_l
            $this.dy = $dy_l
            $this.image = $image_l
            $this.width = $width_l
            $this.height = $height_l
            return $this
        }
        [void] paintControl_1($event_) {
            $gc = $event_.gc
            $affineTransform = [Transform]::new().jinit_Transform_1($gc.getDevice_0())
            $affineTransform.translate_2($this.dx, $this.dy)
            $gc.setAntialias_1([SWT]::ON)
            $gc.setInterpolation_1([SWT]::HIGH)
            $gc.drawImage_9($this.image, 0, 0, $this.image.getBounds_0().width, $this.image.getBounds_0().height, 0, 0, $this.width, $this.height)
        }
}


