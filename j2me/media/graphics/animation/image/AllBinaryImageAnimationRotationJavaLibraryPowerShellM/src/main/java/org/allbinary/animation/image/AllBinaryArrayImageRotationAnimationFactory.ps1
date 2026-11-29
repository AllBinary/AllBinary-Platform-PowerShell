# Generated Code Do Not Modify
# package org.allbinary.animation.image

class AllBinaryArrayImageRotationAnimationFactory : BaseImageAnimationFactory {
    [object] $imageArray = $null
    [object] $angleIncrement = 0

    [void] initFields_AllBinaryArrayImageRotationAnimationFactory() {
        $this.imageArray = [NullImage]::NULL_IMAGE_ARRAY
    }
    static [object] createFactory_3($image_l, $dx, $dy) {
        $arrayImageRotationAnimationFactory = [AllBinaryArrayImageRotationAnimationFactory]::new().jinit_AllBinaryArrayImageRotationAnimationFactory_5($image_l, $image_l.getWidth_0(), $image_l.getHeight_0(), [JR]::idiv([AngleFactory]::getInstance_0().TOTAL_ANGLE, [GameConfigurationCentral]::getInstance_0().getGameControlFidelity_0()), [AnimationBehaviorFactory]::getInstance_0())
        $arrayImageRotationAnimationFactory.initDXY_2($dx, $dy)
        return $arrayImageRotationAnimationFactory
        return $null
    }
    static [object] createFactoryA_4($image_l, $dx, $dy, $angleIncrement_l) {
        $arrayImageRotationAnimationFactory = [AllBinaryArrayImageRotationAnimationFactory]::new().jinit_AllBinaryArrayImageRotationAnimationFactory_5($image_l, $image_l.getWidth_0(), $image_l.getHeight_0(), $angleIncrement_l, [AnimationBehaviorFactory]::getInstance_0())
        $arrayImageRotationAnimationFactory.initDXY_2($dx, $dy)
        return $arrayImageRotationAnimationFactory
        return $null
    }
    [object] jinit_AllBinaryArrayImageRotationAnimationFactory_5($image_l, $width, $height, $angleIncrement_l, $animationBehaviorFactory_l) {
        $this.jinit_BaseImageAnimationFactory_7($image_l, [PrimitiveIntUtil]::getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory_l)
        $this.initFields_AllBinaryArrayImageRotationAnimationFactory()
        $this.angleIncrement = $angleIncrement_l
        $this.init_0()
        return $this
    }
    [void] init_0() {
        $this.setImageArray_1([ImageToRotationImageArrayUtil]::getInstance_0().generate_3($this.getImage_0(), $this.getAngleIncrement_0(), [AngleFactory]::getInstance_0().TOTAL_ANGLE))
    }
    [void] initDXY_2($dx, $dy) {
        $this.animationFactoryInitializationVisitor.dx = $dx
        $this.animationFactoryInitializationVisitor.dy = $dy
        $this.animationFactoryInitializationVisitor.originalDx = $dx
        $this.animationFactoryInitializationVisitor.originalDy = $dy
    }
    [object] getInstance_1($instanceId) {
        $scaledImageArray = [object[]]::new($this.imageArray.Length)
        $size = $scaledImageArray.Length
        $image_l = $this.getImage_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $scaledImageArray[$index] = $this.animationFactoryImageScaleUtil.createImage_5($image_l, $image_l.getWidth_0(), $image_l.getHeight_0(), $this.scaleProperties.scaleWidth, $this.scaleProperties.scaleHeight)
        }
        if ((($this.animationFactoryInitializationVisitor.dx -ne 0) -or ($this.animationFactoryInitializationVisitor.dy -ne 0))) {
            $this.animationFactoryImageScaleUtil.processAdjust_1($this)
            return [AdjustedImageArrayRotationAnimation]::new().jinit_AdjustedImageArrayRotationAnimation_6($scaledImageArray, [AngleInfo]::getInstance_1([JR]::i16($this.getAngleIncrement_0())), [AngleFactory]::getInstance_0().TOTAL_ANGLE, $this.animationFactoryInitializationVisitor.dx, $this.animationFactoryInitializationVisitor.dy, $this.animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return [ImageArrayRotationAnimation]::new().jinit_ImageArrayRotationAnimation_4($scaledImageArray, [AngleInfo]::getInstance_1([JR]::i16($this.getAngleIncrement_0())), [AngleFactory]::getInstance_0().TOTAL_ANGLE, $this.animationBehaviorFactory.getOrCreateInstance_0())
        }
        return $null
    }
    [void] setImageArray_1($imageArray_l) {
        $this.imageArray = $imageArray_l
    }
    [object] getAngleIncrement_0() {
        return $this.angleIncrement
        return $null
    }
}


