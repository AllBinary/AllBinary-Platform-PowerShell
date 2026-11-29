# Generated Code Do Not Modify
# package org.allbinary.animation.image

class AllBinaryAndroidImageRotationAnimationFactory : BaseImageAnimationFactory {
    [object] $angleIncrement = 0
    [object] $resizeCanvasForRotation = $false

    [void] initFields_AllBinaryAndroidImageRotationAnimationFactory() {
    }
    static [object] createFactory_4($image_l, $width, $height, $animationBehaviorFactory_l) {
        return [AllBinaryAndroidImageRotationAnimationFactory]::new().jinit_AllBinaryAndroidImageRotationAnimationFactory_6($image_l, $width, $height, [JR]::i16(([JR]::idiv([AngleFactory]::getInstance_0().TOTAL_ANGLE, [GameConfigurationCentral]::getInstance_0().getGameControlFidelity_0()))), $animationBehaviorFactory_l, $false)
        return $null
    }
    static [object] createFactoryA_5($image_l, $width, $height, $angleIncrement_l, $animationBehaviorFactory_l) {
        return [AllBinaryAndroidImageRotationAnimationFactory]::new().jinit_AllBinaryAndroidImageRotationAnimationFactory_6($image_l, $width, $height, $angleIncrement_l, $animationBehaviorFactory_l, $false)
        return $null
    }
    static [object] createFactoryU_2($image_l, $animationBehaviorFactory_l) {
        $androidImageRotationAnimationFactory = [AllBinaryAndroidImageRotationAnimationFactory]::new().jinit_AllBinaryAndroidImageRotationAnimationFactory_6($image_l, $image_l.getWidth_0(), $image_l.getHeight_0(), [JR]::i16(([JR]::idiv([AngleFactory]::getInstance_0().TOTAL_ANGLE, [GameConfigurationCentral]::getInstance_0().getGameControlFidelity_0()))), $animationBehaviorFactory_l, $false)
        $androidImageRotationAnimationFactory.init_2([JR]::i32(-(([int]$image_l.getWidth_0() -shr 2))), [JR]::i32(-(([int]$image_l.getHeight_0() -shr 2))))
        return $androidImageRotationAnimationFactory
        return $null
    }
    static [object] createFactoryDXYU_4($image_l, $dx, $dy, $animationBehaviorFactory_l) {
        $androidImageRotationAnimationFactory = [AllBinaryAndroidImageRotationAnimationFactory]::new().jinit_AllBinaryAndroidImageRotationAnimationFactory_6($image_l, $image_l.getWidth_0(), $image_l.getHeight_0(), [JR]::i16(([JR]::idiv([AngleFactory]::getInstance_0().TOTAL_ANGLE, [GameConfigurationCentral]::getInstance_0().getGameControlFidelity_0()))), $animationBehaviorFactory_l, $false)
        $androidImageRotationAnimationFactory.init_2($dx, $dy)
        return $androidImageRotationAnimationFactory
        return $null
    }
    static [object] createFactoryADXY_8($image_l, $width, $height, $dx, $dy, $angleIncrement_l, $animationBehaviorFactory_l, $resizeCanvasForRotation_l) {
        $androidImageRotationAnimationFactory = [AllBinaryAndroidImageRotationAnimationFactory]::new().jinit_AllBinaryAndroidImageRotationAnimationFactory_6($image_l, $width, $height, $angleIncrement_l, $animationBehaviorFactory_l, $resizeCanvasForRotation_l)
        $androidImageRotationAnimationFactory.init_2($dx, $dy)
        return $androidImageRotationAnimationFactory
        return $null
    }
    [void] init_2($dx, $dy) {
        $this.animationFactoryInitializationVisitor.dx = $dx
        $this.animationFactoryInitializationVisitor.dy = $dy
        $this.animationFactoryInitializationVisitor.originalDx = $dx
        $this.animationFactoryInitializationVisitor.originalDy = $dy
    }
    [object] jinit_AllBinaryAndroidImageRotationAnimationFactory_6($image_l, $width, $height, $angleIncrement_l, $animationBehaviorFactory_l, $resizeCanvasForRotation_l) {
        $this.jinit_BaseImageAnimationFactory_7($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory_l)
        $this.initFields_AllBinaryAndroidImageRotationAnimationFactory()
        $this.angleIncrement = $angleIncrement_l
        $this.resizeCanvasForRotation = $resizeCanvasForRotation_l
        return $this
    }
    [object] getCanvasImage_0() {
        $features = [Features]::getInstance_0()
        if (($this.resizeCanvasForRotation -and (-not $features.isDefault_1([OpenGLFeatureFactory]::getInstance_0().OPENGL)))) {
            return [ImageCopyUtil]::getInstance_0().createImageScale_3($this.getImage_0(), [JR]::f32(1.44), $false)
        } else {
            return $this.getImage_0()
        }
        return $null
    }
    [object] getInstance_1($instanceId) {
        $canvasImage = $this.getCanvasImage_0()
        $scaledImage = $this.animationFactoryImageScaleUtil.createImage_5($canvasImage, $this.animationFactoryInitializationVisitor.width, $this.animationFactoryInitializationVisitor.height, $this.scaleProperties.scaleWidth, $this.scaleProperties.scaleHeight)
        $copyOfScaledImage = [ImageCopyUtil]::getInstance_0().createImage_1($scaledImage)
        if ((($this.animationFactoryInitializationVisitor.dx -ne 0) -or ($this.animationFactoryInitializationVisitor.dy -ne 0))) {
            $this.animationFactoryImageScaleUtil.processAdjust_1($this)
            return [AllBinaryAdjustedAndroidImageRotationAnimation]::new().jinit_AllBinaryAdjustedAndroidImageRotationAnimation_7($scaledImage, $copyOfScaledImage, [AngleInfo]::getInstance_1($this.angleIncrement), [AngleFactory]::getInstance_0().TOTAL_ANGLE, $this.animationFactoryInitializationVisitor.dx, $this.animationFactoryInitializationVisitor.dy, $this.animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return [AllBinaryFlickerAndroidImageRotationAnimation]::new().jinit_AllBinaryFlickerAndroidImageRotationAnimation_5($scaledImage, $copyOfScaledImage, [AngleInfo]::getInstance_1($this.angleIncrement), [AngleFactory]::getInstance_0().TOTAL_ANGLE, $this.animationBehaviorFactory.getOrCreateInstance_0())
        }
        return $null
    }
}


