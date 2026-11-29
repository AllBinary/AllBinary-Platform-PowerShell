# Generated Code Do Not Modify
# package org.allbinary.animation.image

class ImageAnimationFactory : BaseImageAnimationFactory {

    [void] initFields_ImageAnimationFactory() {
    }
    static [object] createFactory_1($image_l) {
        return [ImageAnimationFactory]::new().jinit_ImageAnimationFactory_6($image_l, $image_l.getWidth_0(), $image_l.getHeight_0(), 0, 0, [AnimationBehaviorFactory]::getInstance_0())
        return $null
    }
    [object] jinit_ImageAnimationFactory_6($image_l, $width, $height, $dx, $dy, $animationBehaviorFactory_l) {
        $this.jinit_BaseImageAnimationFactory_7($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), $width, $height, $dx, $dy, $animationBehaviorFactory_l)
        $this.initFields_ImageAnimationFactory()
        return $this
    }
    [object] getInstance_1($instanceId) {
        $scaledImage = $this.animationFactoryImageScaleUtil.createImage_5($this.getImage_0(), $this.animationFactoryInitializationVisitor.width, $this.animationFactoryInitializationVisitor.height, $this.scaleProperties.scaleWidth, $this.scaleProperties.scaleHeight)
        $openGLUtil = [OpenGLUtil]::getInstance_0()
        $scaledImage = $openGLUtil.addImage_1($scaledImage)
        if ((($this.animationFactoryInitializationVisitor.dx -ne 0) -or ($this.animationFactoryInitializationVisitor.dy -ne 0))) {
            $this.animationFactoryImageScaleUtil.processAdjust_1($this)
            return [AdjustedImageAnimation]::new().jinit_AdjustedImageAnimation_4($scaledImage, $this.animationFactoryInitializationVisitor.dx, $this.animationFactoryInitializationVisitor.dy, $this.animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return [ImageAnimation]::new().jinit_ImageAnimation_2($scaledImage, $this.animationBehaviorFactory.getOrCreateInstance_0())
        }
        return $null
    }
}


