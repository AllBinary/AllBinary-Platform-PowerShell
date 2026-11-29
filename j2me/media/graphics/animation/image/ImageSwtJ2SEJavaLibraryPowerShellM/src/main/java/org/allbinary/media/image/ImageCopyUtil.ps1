# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageCopyUtil : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $gameFeatureFactory = $null
    [object] $features = $null
    [object] $openGLFeatureFactory = $null
    [object] $openGLUtil = $null
    [object] $openGLESImageExclusionUtil = $null
    [object] $NO_COPY = $null
    [object] $UNABLE = $null
    [object] $INFORMATION = $null
    [object] $LEADERBOARD = $null
    static [object] $instance = $null

    static ImageCopyUtil() {
        [ImageCopyUtil]::instance = [ImageCopyUtil]::new().jinit_ImageCopyUtil_0()
    }

    [void] initFields_ImageCopyUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.gameFeatureFactory = [GameFeatureFactory]::getInstance_0()
        $this.features = [Features]::getInstance_0()
        $this.openGLFeatureFactory = [OpenGLFeatureFactory]::getInstance_0()
        $this.openGLUtil = [OpenGLUtil]::getInstance_0()
        $this.openGLESImageExclusionUtil = [OpenGLESImageExclusionUtil]::getInstance_0()
        $this.NO_COPY = 'SWT should not copy images after initial loading as the alpha is not honored'
        $this.UNABLE = 'Unable to scale image without dimensions'
        $this.INFORMATION = 'about_'
        $this.LEADERBOARD = 'leaderboard'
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
        if ($this.features.isFeature_1($this.openGLFeatureFactory.OPENGL)) {
            $image = $originalImage
            $image = [SwtOpenGLESImageBridge]::addImage_2($this.openGLUtil, $image)
            return $image
        } else {
            return $this.createImage_1($originalImage)
        }
        return $null
    }
    [object] createImage_1($originalImage) {
        if ((-not $this.features.isFeature_1($this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))) {
            $this.logUtil.putF_3($this.NO_COPY, $this, $this.commonStrings.CONSTRUCTOR)
            return $originalImage
        }
        $originalImage2 = $originalImage
        if ($this.features.isFeature_1($this.openGLFeatureFactory.OPENGL)) {
            if (($originalImage.getType_0() -ge [OpenGLESImage]::TYPE)) {
                $openGLESImage = [SwtOpenGLESImageBridge]::getOpenGLESImage_1($originalImage)
                $originalImage2 = [SwtOpenGLESImageBridge]::getBitmapImage_1($openGLESImage)
            }
        }
        $image = $null
        if ($originalImage2.isMutable_0()) {
            $originalMutableImage = $originalImage2
            $image = [SwtMutableImage]::new().jinit_SwtMutableImage_1([SwtDeviceComponent]::createImage_1($originalMutableImage.image.getImageData_0()))
        } else {
            $originalImmutableImage = $originalImage2
            $image = [SwtMutableImage]::new().jinit_SwtMutableImage_1([SwtDeviceComponent]::createImage_1($originalImmutableImage.image.getImageData_0()))
        }
        $image = [SwtOpenGLESImageBridge]::addImage_2($this.openGLUtil, $image)
        return $image
        return $null
    }
    [object] createImageWH_4($originalImage, $width, $height, $mutable) {
        $originalImage2 = $originalImage
        if ((-not $this.features.isFeature_1($this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))) {
            $this.logUtil.putF_3($this.NO_COPY, $this, $this.commonStrings.CONSTRUCTOR)
            return $originalImage
        }
        if ($this.features.isFeature_1($this.openGLFeatureFactory.OPENGL)) {
            if ([SwtOpenGLESImageBridge]::isCustomScaling_2($this.openGLESImageExclusionUtil, $originalImage)) {
                return $this.createImage2_4($originalImage, $width, $height, $mutable)
            }
            if (($originalImage.getType_0() -ge [OpenGLESImage]::TYPE)) {
                $openGLESImage = [SwtOpenGLESImageBridge]::getOpenGLESImage_1($originalImage)
                $originalImage2 = [SwtOpenGLESImageBridge]::getBitmapImage_1($openGLESImage)
            }
        }
        $image = $null
        if (($originalImage2.isMutable_0() -and $mutable)) {
            $originalMutableImage = $originalImage2
            if ((-not [JR]::isNull($originalMutableImage.getImage_0()))) {
                $imageData2 = $originalMutableImage.image.getImageData_0()
                $imageData = $imageData2.scaledTo_2($width, $height)
                $image = [SwtMutableImage]::new().jinit_SwtMutableImage_1([SwtDeviceComponent]::createImage_1($imageData))
            } else {
                $image = [SwtMutableImage]::new().jinit_SwtMutableImage_2($originalMutableImage.getName_0(), [PostLoadSwtMutableImageProcessor]::new().jinit_PostLoadSwtMutableImageProcessor_1($originalMutableImage))
            }
        } else {
            $originalImmutableImage = $originalImage2
            if ((-not [JR]::isNull($originalImmutableImage.getImage_0()))) {
                $imageData2 = $originalImmutableImage.image.getImageData_0()
                if ((($width -gt 0) -and ($height -gt 0))) {
                    $imageData = $imageData2.scaledTo_2($width, $height)
                    $image = [SwtImmutableImage]::new().jinit_SwtImmutableImage_2($originalImage.getName_0(), [SwtDeviceComponent]::createImage_1($imageData))
                } else {
                    $this.logUtil.putF_3($this.UNABLE, $this, $this.commonStrings.CONSTRUCTOR)
                    $image = [SwtImmutableImage]::new().jinit_SwtImmutableImage_2($originalImmutableImage.getName_0(), [PostLoadSwtImmutableImageProcessor]::new().jinit_PostLoadSwtImmutableImageProcessor_1($originalImmutableImage))
                }
            } else {
                $image = [SwtImmutableImage]::new().jinit_SwtImmutableImage_2($originalImmutableImage.getName_0(), [PostLoadSwtImmutableImageProcessor]::new().jinit_PostLoadSwtImmutableImageProcessor_1($originalImmutableImage))
            }
        }
        $image = [SwtOpenGLESImageBridge]::addImage_2($this.openGLUtil, $image)
        return $image
        return $null
    }
    [object] createImage2_4($originalImage, $width, $height, $mutable) {
        $originalImage2 = $originalImage
        if ((-not $this.features.isFeature_1($this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))) {
            $this.logUtil.putF_3($this.NO_COPY, $this, $this.commonStrings.CONSTRUCTOR)
            return $originalImage
        }
        $image = $null
        if ($this.features.isFeature_1($this.openGLFeatureFactory.OPENGL)) {
            $displayInfoSingleton = [DisplayInfoSingleton]::getInstance_0()
            if (($originalImage.getType_0() -ge [OpenGLESImage]::TYPE)) {
                $openGLESImage = [SwtOpenGLESImageBridge]::getOpenGLESImage_1($originalImage)
                $openGLESImageProperties = $openGLESImage.openGLESImageProperties
                $openGLWidth = $openGLESImage.openGLBitmap.getWidth_0()
                $openGLHeight = $openGLESImage.openGLBitmap.getHeight_0()
                $openGLESImageProperties.scaleX2 = ([JR]::f32(([JR]::f32($width)) / [JR]::f32($openGLWidth)))
                $openGLESImageProperties.scaleX = $openGLESImageProperties.scaleX2
                $openGLESImageProperties.scaleY2 = ([JR]::f32(([JR]::f32($height)) / [JR]::f32($openGLHeight)))
                $openGLESImageProperties.scaleY = $openGLESImageProperties.scaleY2
                $openGLESImageProperties.scaleX = [JR]::f32($openGLESImageProperties.scaleX * [JR]::f32(0.75))
                $openGLESImageProperties.scaleY = [JR]::f32($openGLESImageProperties.scaleY * [JR]::f32(0.75))
                if ((($originalImage.getHeight_0() % 2) -ne 0)) {
                    $openGLESImageProperties.scaleX2 = [JR]::f32($openGLESImageProperties.scaleX2 + [JR]::f32([JR]::f32(1.0) / [JR]::f32($openGLWidth)))
                    $openGLESImageProperties.scaleY2 = [JR]::f32($openGLESImageProperties.scaleY2 + [JR]::f32([JR]::f32(1.0) / [JR]::f32($openGLHeight)))
                }
                $image = [SwtOpenGLESImageBridge]::asImage_1($openGLESImage)
            } else {
                $image = $originalImage
                $openGLESImage = [SwtOpenGLESImageBridge]::getOpenGLESImage_1([SwtOpenGLESImageBridge]::addImage_2($this.openGLUtil, $image))
                $openGLESImageProperties = $openGLESImage.openGLESImageProperties
                $openGLESImageProperties.scaleX2 = ([JR]::f32(([JR]::f32($width)) / [JR]::f32($openGLESImage.getWidth_0())))
                $openGLESImageProperties.scaleX = $openGLESImageProperties.scaleX2
                $openGLESImageProperties.scaleY2 = ([JR]::f32(([JR]::f32($height)) / [JR]::f32($openGLESImage.getHeight_0())))
                $openGLESImageProperties.scaleY = $openGLESImageProperties.scaleY2
                if ($image.getName_0().startsWith_1($this.INFORMATION)) {
                    $openGLESImage.openGLESImageTranslate = [OpenGLESDeviceImageTranslate]::new().jinit_OpenGLESDeviceImageTranslate_0()
                    $openGLESDeviceImageTranslate = $openGLESImage.openGLESImageTranslate
                    $openGLESDeviceImageTranslate.translateX = [JR]::f32([JR]::f32([JR]::f32($displayInfoSingleton.getLastWidth_0()) / [JR]::f32(1.4)) / $openGLESImageProperties.scaleX)
                    $openGLESDeviceImageTranslate.translateY = [JR]::f32([JR]::f32([JR]::idiv($displayInfoSingleton.getLastHeight_0(), 4)) / $openGLESImageProperties.scaleY)
                    $openGLESImageProperties.scaleX = [JR]::f32($openGLESImageProperties.scaleX * [JR]::f32(0.25))
                    $openGLESImageProperties.scaleY = [JR]::f32($openGLESImageProperties.scaleY * [JR]::f32(0.25))
                } else {
                    $openGLESImageProperties.scaleX = [JR]::f32($openGLESImageProperties.scaleX * [JR]::f32(0.75))
                    $openGLESImageProperties.scaleY = [JR]::f32($openGLESImageProperties.scaleY * [JR]::f32(0.75))
                    if ($image.getName_0().startsWith_1($this.LEADERBOARD)) {
                        $openGLESImage.openGLESImageTranslate = [OpenGLESDeviceImageTranslate]::new().jinit_OpenGLESDeviceImageTranslate_0()
                        $openGLESDeviceImageTranslate = $openGLESImage.openGLESImageTranslate
                        $openGLESDeviceImageTranslate.translateX = [JR]::f32([JR]::f32([JR]::idiv([JR]::i32(-$displayInfoSingleton.getLastWidth_0()), 40)) / $openGLESImageProperties.scaleX)
                    }
                    if ($image.getName_0().startsWith_1($this.LEADERBOARD)) {
                    } else {
                        $openGLESImageProperties.scaleX = [JR]::f32(1.0)
                        $openGLESImageProperties.scaleY = [JR]::f32(1.0)
                    }
                }
                $image = [SwtOpenGLESImageBridge]::asImage_1($openGLESImage)
            }
        } else {
            if (($originalImage2.isMutable_0() -and $mutable)) {
                $originalMutableImage = $originalImage2
                if ((-not [JR]::isNull($originalMutableImage.getImage_0()))) {
                    $imageData2 = $originalMutableImage.image.getImageData_0()
                    $imageData = $imageData2.scaledTo_2($width, $height)
                    $image = [SwtMutableImage]::new().jinit_SwtMutableImage_1([SwtDeviceComponent]::createImage_1($imageData))
                } else {
                    $image = [SwtMutableImage]::new().jinit_SwtMutableImage_2($originalMutableImage.getName_0(), [PostLoadSwtMutableImageProcessor]::new().jinit_PostLoadSwtMutableImageProcessor_1($originalMutableImage))
                }
            } else {
                $originalImmutableImage = $originalImage2
                if ((-not [JR]::isNull($originalImmutableImage.getImage_0()))) {
                    $imageData2 = $originalImmutableImage.image.getImageData_0()
                    $imageData = $imageData2.scaledTo_2($width, $height)
                    $image = [SwtImmutableImage]::new().jinit_SwtImmutableImage_2($originalImage.getName_0(), [SwtDeviceComponent]::createImage_1($imageData))
                } else {
                    $image = [SwtImmutableImage]::new().jinit_SwtImmutableImage_2($originalImmutableImage.getName_0(), [PostLoadSwtImmutableImageProcessor]::new().jinit_PostLoadSwtImmutableImageProcessor_1($originalImmutableImage))
                }
            }
            $image = [SwtOpenGLESImageBridge]::addImage_2($this.openGLUtil, $image)
        }
        return $image
        return $null
    }
    [object] createImageScale_3($originalImage, $canvasScale, $resize) {
        if ((-not $this.features.isFeature_1($this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))) {
            $this.logUtil.putF_3($this.NO_COPY, $this, $this.commonStrings.CONSTRUCTOR)
            return $originalImage
        }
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
        $image = $this.createImageWH_4($originalImage, $newWidth, $newHeight, $true)
        if ($image.isMutable_0()) {
            $originalImageData = ($originalImage.getImage_0()).getImageData_0()
            $mutableImage2 = $image
            $halfWidthDelta = [JR]::idiv(([JR]::i32($newWidth - $originalImage.getWidth_0())), 2)
            $halfHeightDelta = [JR]::idiv(([JR]::i32($newHeight - $originalImage.getHeight_0())), 2)
            $originalPixelArray = [int[]]::new([JR]::imul($originalImage.getWidth_0(), $originalImage.getHeight_0()))
            $newPixelArray = [int[]]::new([JR]::imul($image.getWidth_0(), $image.getHeight_0()))
            $width = $originalImage.getWidth_0()
            $height = $originalImage.getHeight_0()
            $i = 0
            for (; ($i -lt $height); $i++) {
                $originalImageData.getPixels_5(0, $i, $width, $originalPixelArray, ([JR]::imul($i, $width)))
            }
            $index = $halfWidthDelta
            for (; ($index -lt $width); $index++) {
                $index2 = $halfHeightDelta
                for (; ($index2 -lt $height); $index2++) {
                    $newPixelArray[[JR]::i32($index + ([JR]::imul($index2, $width)))] = $originalPixelArray[[JR]::i32(([JR]::i32($index - $halfWidthDelta)) + ([JR]::imul(([JR]::i32($index2 - $halfHeightDelta)), $width)))]
                }
            }
            ($mutableImage2.getImage_0()).getImageData_0().setPixels_5(0, 0, $image.getWidth_0(), $newPixelArray, 0)
            return $image
        } else {
            $originalImmutableImage = $image
            $originalImageData = ($originalImage.getImage_0()).getImageData_0()
            $halfWidthDelta = [JR]::idiv(([JR]::i32($newWidth - $originalImage.getWidth_0())), 2)
            $halfHeightDelta = [JR]::idiv(([JR]::i32($newHeight - $originalImage.getHeight_0())), 2)
            $originalPixelArray = [int[]]::new([JR]::imul($originalImage.getWidth_0(), $originalImage.getHeight_0()))
            $newPixelArray = [int[]]::new([JR]::imul($image.getWidth_0(), $image.getHeight_0()))
            $width = $originalImage.getWidth_0()
            $height = $originalImage.getHeight_0()
            $i = 0
            for (; ($i -lt $height); $i++) {
                $originalImageData.getPixels_5(0, $i, $width, $originalPixelArray, ([JR]::imul($i, $width)))
            }
            $index = $halfWidthDelta
            for (; ($index -lt $width); $index++) {
                $index2 = $halfHeightDelta
                for (; ($index2 -lt $height); $index2++) {
                    $newPixelArray[[JR]::i32($index + ([JR]::imul($index2, $width)))] = $originalPixelArray[[JR]::i32(([JR]::i32($index - $halfWidthDelta)) + ([JR]::imul(([JR]::i32($index2 - $halfHeightDelta)), $width)))]
                }
            }
            ($originalImmutableImage.getImage_0()).getImageData_0().setPixels_5(0, 0, $image.getWidth_0(), $newPixelArray, 0)
            return $image
        }
        return $null
    }
}


