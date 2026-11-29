# Generated Code Do Not Modify
# package org.allbinary.animation.image

class ImageRotationAnimationFactory : BaseImageAnimationFactory {
    [object] $angleIncrement = 0

    [void] initFields_ImageRotationAnimationFactory() {
    }
    [object] jinit_ImageRotationAnimationFactory_7($image_l, $width, $height, $dx, $dy, $angleIncrement_l, $animationBehaviorFactory_l) {
        $this.jinit_BaseImageAnimationFactory_7($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory_l)
        $this.initFields_ImageRotationAnimationFactory()
        $this.angleIncrement = $angleIncrement_l
        $this.animationFactoryInitializationVisitor.dx = $dx
        $this.animationFactoryInitializationVisitor.dy = $dy
        return $this
    }
    [object] getInstance_1($instanceId) {
        if ((($this.animationFactoryInitializationVisitor.dx -ne 0) -or ($this.animationFactoryInitializationVisitor.dy -ne 0))) {
            $this.animationFactoryImageScaleUtil.processAdjust_1($this)
            return [AdjustedImageBaseRotationAnimation]::new().jinit_AdjustedImageBaseRotationAnimation_6($this.getImage_0(), [AngleInfo]::getInstance_1($this.angleIncrement), [AngleFactory]::getInstance_0().TOTAL_ANGLE, $this.animationFactoryInitializationVisitor.dx, $this.animationFactoryInitializationVisitor.dy, $this.animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return [ImageBaseRotationAnimation]::new().jinit_ImageBaseRotationAnimation_4($this.getImage_0(), [AngleInfo]::getInstance_1($this.angleIncrement), [AngleFactory]::getInstance_0().TOTAL_ANGLE, $this.animationBehaviorFactory.getOrCreateInstance_0())
        }
        return $null
    }
    [object] getAngleIncrementP_0() {
        return $this.angleIncrement
        return $null
    }
}


