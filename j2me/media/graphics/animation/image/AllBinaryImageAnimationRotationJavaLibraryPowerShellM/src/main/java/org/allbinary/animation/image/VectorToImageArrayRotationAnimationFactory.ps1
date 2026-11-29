# Generated Code Do Not Modify
# package org.allbinary.animation.image

class VectorToImageArrayRotationAnimationFactory : BaseImageAnimationFactory {
    [object] $imageArray = $null
    [object] $angleIncrement = 0

    [void] initFields_VectorToImageArrayRotationAnimationFactory() {
        $this.imageArray = [NullImage]::NULL_IMAGE_ARRAY
    }
    [object] jinit_VectorToImageArrayRotationAnimationFactory_3($vectorInfo, $basicColor, $animationBehaviorFactory_l) {
        $this.jinit_BaseImageAnimationFactory_7([AnimationFrameToImageUtil]::getInstance_0().getInstanceTranslate_3($vectorInfo.getWidth_0(), $vectorInfo.getHeight_0(), [VectorAnimation]::createVectorAnimation_3($vectorInfo.getPoints_0(), $basicColor, $animationBehaviorFactory_l.getOrCreateInstance_0())), [PrimitiveIntUtil]::getArrayInstance_0(), 0, 0, 0, 0, $animationBehaviorFactory_l)
        $this.initFields_VectorToImageArrayRotationAnimationFactory()
        $this.init_0()
        return $this
    }
    [void] init_0() {
        $angleFactory = [AngleFactory]::getInstance_0()
        $this.angleIncrement = [JR]::idiv($angleFactory.TOTAL_ANGLE, [GameConfigurationCentral]::getInstance_0().getGameControlFidelity_0())
        $this.imageArray = [ImageToRotationImageArrayUtil]::getInstance_0().generate_3($this.getImage_0(), $this.getAngleIncrement_0(), $angleFactory.TOTAL_ANGLE)
    }
    [object] getInstance_1($instanceId) {
        if ((($this.animationFactoryInitializationVisitor.dx -ne 0) -or ($this.animationFactoryInitializationVisitor.dy -ne 0))) {
            return [AdjustedImageArrayRotationAnimation]::new().jinit_AdjustedImageArrayRotationAnimation_6($this.imageArray, [AngleInfo]::getInstance_1([JR]::i16($this.getAngleIncrement_0())), [AngleFactory]::getInstance_0().TOTAL_ANGLE, $this.animationFactoryInitializationVisitor.dx, $this.animationFactoryInitializationVisitor.dy, $this.animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return [AdjustedImageArrayRotationAnimation]::createAnimation_4($this.imageArray, [AngleInfo]::getInstance_1([JR]::i16($this.angleIncrement)), [AngleFactory]::getInstance_0().TOTAL_ANGLE, $this.animationBehaviorFactory.getOrCreateInstance_0())
        }
        return $null
    }
    [object] getAngleIncrement_0() {
        return $this.angleIncrement
        return $null
    }
    [void] setInitialScale_1($scaleProperties_l) {
    }
}


