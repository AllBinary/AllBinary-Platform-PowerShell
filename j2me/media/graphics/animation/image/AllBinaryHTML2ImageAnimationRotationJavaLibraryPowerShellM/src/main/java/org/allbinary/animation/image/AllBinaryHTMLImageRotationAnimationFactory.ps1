# Generated Code Do Not Modify
# package org.allbinary.animation.image

class AllBinaryHTMLImageRotationAnimationFactory : BaseImageAnimationFactory {
    [object] $angleIncrement = 0

    [void] initFields_AllBinaryHTMLImageRotationAnimationFactory() {
    }
    static [object] createFactoryADXY_7($image_l, $width, $height, $dx, $dy, $angleIncrement_l, $animationBehaviorFactory_l) {
        $htmlImageRotationAnimationFactory = [AllBinaryHTMLImageRotationAnimationFactory]::new().jinit_AllBinaryHTMLImageRotationAnimationFactory_5($image_l, $width, $height, $angleIncrement_l, $animationBehaviorFactory_l)
        $htmlImageRotationAnimationFactory.init_2($dx, $dy)
        return $htmlImageRotationAnimationFactory
        return $null
    }
    [object] jinit_AllBinaryHTMLImageRotationAnimationFactory_5($image_l, $width, $height, $angleIncrement_l, $animationBehaviorFactory_l) {
        $this.jinit_BaseImageAnimationFactory_7($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory_l)
        $this.initFields_AllBinaryHTMLImageRotationAnimationFactory()
        $this.angleIncrement = $angleIncrement_l
        return $this
    }
    [void] init_2($dx, $dy) {
        $this.animationFactoryInitializationVisitor.dx = $dx
        $this.animationFactoryInitializationVisitor.dy = $dy
        $this.animationFactoryInitializationVisitor.originalDx = $dx
        $this.animationFactoryInitializationVisitor.originalDy = $dy
    }
    [object] getInstance_1($instanceId) {
        $scaledImage = $this.animationFactoryImageScaleUtil.createImage_5($this.getImage_0(), $this.animationFactoryInitializationVisitor.width, $this.animationFactoryInitializationVisitor.height, $this.scaleProperties.scaleWidth, $this.scaleProperties.scaleHeight)
        $copyOfScaledImage = [ImageCopyUtil]::getInstance_0().createImage_1($scaledImage)
        if ((($this.animationFactoryInitializationVisitor.dx -ne 0) -or ($this.animationFactoryInitializationVisitor.dy -ne 0))) {
            $this.animationFactoryImageScaleUtil.processAdjust_1($this)
            return [AllBinaryAdjustedHTMLImageRotationAnimation]::new().jinit_AllBinaryAdjustedHTMLImageRotationAnimation_7($scaledImage, $copyOfScaledImage, [AngleInfo]::getInstance_1($this.getAngleIncrement_0()), [AngleFactory]::getInstance_0().TOTAL_ANGLE, $this.animationFactoryInitializationVisitor.dx, $this.animationFactoryInitializationVisitor.dy, $this.animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return [AllBinaryHTMLImageRotationAnimation]::new().jinit_AllBinaryHTMLImageRotationAnimation_5($scaledImage, $copyOfScaledImage, [AngleInfo]::getInstance_1($this.angleIncrement), [AngleFactory]::getInstance_0().TOTAL_ANGLE, $this.animationBehaviorFactory.getOrCreateInstance_0())
        }
        return $null
    }
    [object] getAngleIncrement_0() {
        return $this.angleIncrement
        return $null
    }
}


