# Generated Code Do Not Modify
# package org.allbinary.animation.image

class AllBinaryJ2SEImageRotationAnimationFactory : BaseImageAnimationFactory {
    [object] $angleIncrementP = 0
    [object] $resizeCanvasForRotation = $false

    [void] initFields_AllBinaryJ2SEImageRotationAnimationFactory() {
    }
    static [object] createDXY_8($image_l, $width, $height, $dx, $dy, $angleIncrement, $animationBehaviorFactory_l, $resizeCanvasForRotation_l) {
        $imageRotationAnimationFactory = [AllBinaryJ2SEImageRotationAnimationFactory]::new().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6($image_l, $width, $height, $angleIncrement, $animationBehaviorFactory_l, $resizeCanvasForRotation_l)
        $imageRotationAnimationFactory.animationFactoryInitializationVisitor.dx = $dx
        $imageRotationAnimationFactory.animationFactoryInitializationVisitor.dy = $dy
        $imageRotationAnimationFactory.animationFactoryInitializationVisitor.originalDx = $dx
        $imageRotationAnimationFactory.animationFactoryInitializationVisitor.originalDy = $dy
        return $imageRotationAnimationFactory
        return $null
    }
    [object] jinit_AllBinaryJ2SEImageRotationAnimationFactory_6($image_l, $width, $height, $angleIncrement, $animationBehaviorFactory_l, $resizeCanvasForRotation_l) {
        $this.jinit_BaseImageAnimationFactory_7($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory_l)
        $this.initFields_AllBinaryJ2SEImageRotationAnimationFactory()
        $this.angleIncrementP = $angleIncrement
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
        $imageCopyUtil = [ImageCopyUtil]::getInstance_0()
        $canvasImage = $this.getCanvasImage_0()
        $scaledImage = $this.animationFactoryImageScaleUtil.createImage_5($canvasImage, $this.animationFactoryInitializationVisitor.width, $this.animationFactoryInitializationVisitor.height, $this.scaleProperties.scaleWidth, $this.scaleProperties.scaleHeight)
        $openGLUtil = [OpenGLUtil]::getInstance_0()
        $scaledImage = $openGLUtil.addImage_1($scaledImage)
        $copyOfScaledImage = $imageCopyUtil.createImageForRotation_1($scaledImage)
        if ((($this.animationFactoryInitializationVisitor.dx -ne 0) -or ($this.animationFactoryInitializationVisitor.dy -ne 0))) {
            $this.animationFactoryImageScaleUtil.processAdjust_1($this)
            return [AllBinaryAdjustedJ2SEImageRotationAnimation]::new().jinit_AllBinaryAdjustedJ2SEImageRotationAnimation_7($scaledImage, $copyOfScaledImage, [AngleInfo]::getInstance_1($this.angleIncrementP), [AngleFactory]::getInstance_0().TOTAL_ANGLE, $this.animationFactoryInitializationVisitor.dx, $this.animationFactoryInitializationVisitor.dy, $this.animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return [AllBinaryJ2SEImageRotationAnimation]::new().jinit_AllBinaryJ2SEImageRotationAnimation_5($scaledImage, $copyOfScaledImage, [AngleInfo]::getInstance_1($this.angleIncrementP), [AngleFactory]::getInstance_0().TOTAL_ANGLE, $this.animationBehaviorFactory.getOrCreateInstance_0())
        }
        return $null
    }
    [object] getAngleIncrement_0() {
        return $this.angleIncrementP
        return $null
    }
}


