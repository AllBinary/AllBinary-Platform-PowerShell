# Generated Code Do Not Modify
# package org.allbinary.animation.image

class BottomToTopImageAnimationFactory : BaseImageAnimationFactory {

    [void] initFields_BottomToTopImageAnimationFactory() {
    }
    [object] jinit_BottomToTopImageAnimationFactory_2($image_l, $animationBehaviorFactory_l) {
        $this.jinit_BaseImageAnimationFactory_7($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), $image_l.getWidth_0(), $image_l.getHeight_0(), 0, 0, $animationBehaviorFactory_l)
        $this.initFields_BottomToTopImageAnimationFactory()
        return $this
    }
    [object] getInstance_1($instanceId) {
        $scaledImage = $this.animationFactoryImageScaleUtil.createImage_5($this.getImage_0(), $this.animationFactoryInitializationVisitor.width, $this.animationFactoryInitializationVisitor.height, $this.scaleProperties.scaleWidth, $this.scaleProperties.scaleHeight)
        return [BottomToTopImageAnimation]::new().jinit_BottomToTopImageAnimation_2($scaledImage, $this.animationBehaviorFactory.getOrCreateInstance_0())
        return $null
    }
}


