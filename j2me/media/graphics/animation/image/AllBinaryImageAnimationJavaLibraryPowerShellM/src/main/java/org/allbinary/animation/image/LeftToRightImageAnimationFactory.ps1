# Generated Code Do Not Modify
# package org.allbinary.animation.image

class LeftToRightImageAnimationFactory : BaseImageAnimationFactory {

    [void] initFields_LeftToRightImageAnimationFactory() {
    }
    [object] jinit_LeftToRightImageAnimationFactory_5($image_l, $sequenceArray_l, $dx, $dy, $animationBehaviorFactory_l) {
        $this.jinit_BaseImageAnimationFactory_7($image_l, $sequenceArray_l, $image_l.getWidth_0(), $image_l.getHeight_0(), $dx, $dy, $animationBehaviorFactory_l)
        $this.initFields_LeftToRightImageAnimationFactory()
        return $this
    }
    [object] getInstance_1($instanceId) {
        $scaledImage = $this.animationFactoryImageScaleUtil.createImage_5($this.getImage_0(), $this.animationFactoryInitializationVisitor.width, $this.animationFactoryInitializationVisitor.height, $this.scaleProperties.scaleWidth, $this.scaleProperties.scaleHeight)
        if ((($this.animationFactoryInitializationVisitor.dx -ne 0) -or ($this.animationFactoryInitializationVisitor.dy -ne 0))) {
            $this.animationFactoryImageScaleUtil.processAdjust_1($this)
            return [AdjustedLeftToRightImageAnimation]::new().jinit_AdjustedLeftToRightImageAnimation_5($scaledImage, $this.getSequenceArray_0(), $this.animationFactoryInitializationVisitor.dx, $this.animationFactoryInitializationVisitor.dy, $this.animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return [LeftToRightImageAnimation]::new().jinit_LeftToRightImageAnimation_3($scaledImage, $this.getSequenceArray_0(), $this.animationBehaviorFactory.getOrCreateInstance_0())
        }
        return $null
    }
}


