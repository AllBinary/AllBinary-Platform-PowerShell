# Generated Code Do Not Modify
# package org.allbinary.animation.image

class RightToLeftImageAnimationFactory : BaseImageAnimationFactory {

    [void] initFields_RightToLeftImageAnimationFactory() {
    }
    [object] jinit_RightToLeftImageAnimationFactory_4($image_l, $dx, $dy, $animationBehaviorFactory_l) {
        $this.jinit_BaseImageAnimationFactory_7($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), $image_l.getWidth_0(), $image_l.getHeight_0(), $dx, $dy, $animationBehaviorFactory_l)
        $this.initFields_RightToLeftImageAnimationFactory()
        return $this
    }
    [object] getInstance_1($instanceId) {
        $scaledImage = $this.animationFactoryImageScaleUtil.createImage_5($this.getImage_0(), $this.animationFactoryInitializationVisitor.width, $this.animationFactoryInitializationVisitor.height, $this.scaleProperties.scaleWidth, $this.scaleProperties.scaleHeight)
        if ((($this.animationFactoryInitializationVisitor.dx -ne 0) -or ($this.animationFactoryInitializationVisitor.dy -ne 0))) {
            $this.animationFactoryImageScaleUtil.processAdjust_1($this)
            return [AdjustedRightToLeftImageAnimation]::new().jinit_AdjustedRightToLeftImageAnimation_4($scaledImage, $this.animationFactoryInitializationVisitor.dx, $this.animationFactoryInitializationVisitor.dy, $this.animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return [RightToLeftImageAnimation]::new().jinit_RightToLeftImageAnimation_2($scaledImage, $this.animationBehaviorFactory.getOrCreateInstance_0())
        }
        return $null
    }
}


