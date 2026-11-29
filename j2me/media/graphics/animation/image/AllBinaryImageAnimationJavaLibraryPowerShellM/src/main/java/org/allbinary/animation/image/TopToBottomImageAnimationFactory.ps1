# Generated Code Do Not Modify
# package org.allbinary.animation.image

class TopToBottomImageAnimationFactory : BaseImageAnimationFactory {

    [void] initFields_TopToBottomImageAnimationFactory() {
    }
    [object] jinit_TopToBottomImageAnimationFactory_3($image_l, $sequenceArray_l, $animationBehaviorFactory_l) {
        $this.jinit_BaseImageAnimationFactory_7($image_l, $sequenceArray_l, $image_l.getWidth_0(), $image_l.getHeight_0(), 0, 0, $animationBehaviorFactory_l)
        $this.initFields_TopToBottomImageAnimationFactory()
        return $this
    }
    [object] getInstance_1($instanceId) {
        $scaledImage = $this.animationFactoryImageScaleUtil.createImage_5($this.getImage_0(), $this.animationFactoryInitializationVisitor.width, $this.animationFactoryInitializationVisitor.height, $this.scaleProperties.scaleWidth, $this.scaleProperties.scaleHeight)
        return [TopToBottomImageAnimation]::new().jinit_TopToBottomImageAnimation_3($scaledImage, $this.getSequenceArray_0(), $this.animationBehaviorFactory.getOrCreateInstance_0())
        return $null
    }
}


