# Generated Code Do Not Modify
# package org.allbinary.animation.image

class PooledImageArrayRotationAnimationFactory : JObject {
    static [string] $jinterfaces = ' AnimationInterfaceFactoryInterface '
    [object] $allBinaryImageRotationAnimationInfo = $null
    [object] $animationBehaviorFactory = $null

    [void] initFields_PooledImageArrayRotationAnimationFactory() {
        $this.allBinaryImageRotationAnimationInfo = [NullUtil]::getInstance_0().NULL_OBJECT
    }
    static [object] createFactory_2($image, $animationBehaviorFactory_l) {
        $totalAngle = [AngleFactory]::getInstance_0().TOTAL_ANGLE
        $angleIncrement = ([JR]::idiv($totalAngle, [GameConfigurationCentral]::getInstance_0().getGameControlFidelity_0()))
        return [PooledImageArrayRotationAnimationFactory]::new().jinit_PooledImageArrayRotationAnimationFactory_7($image, $image.getWidth_0(), $image.getHeight_0(), [JR]::i32(-(([int]$image.getWidth_0() -shr 2))), [JR]::i32(-(([int]$image.getHeight_0() -shr 2))), $angleIncrement, $animationBehaviorFactory_l)
        return $null
    }
    static [object] createDXY_4($image, $dx, $dy, $animationBehaviorFactory_l) {
        $totalAngle = [AngleFactory]::getInstance_0().TOTAL_ANGLE
        $angleIncrement = ([JR]::idiv($totalAngle, [GameConfigurationCentral]::getInstance_0().getGameControlFidelity_0()))
        return [PooledImageArrayRotationAnimationFactory]::new().jinit_PooledImageArrayRotationAnimationFactory_7($image, $image.getWidth_0(), $image.getHeight_0(), $dx, $dy, $angleIncrement, $animationBehaviorFactory_l)
        return $null
    }
    [object] jinit_PooledImageArrayRotationAnimationFactory_7($image, $width, $height, $dx, $dy, $angleIncrement, $animationBehaviorFactory_l) {
        $this.jinit_JObject_0()
        $this.initFields_PooledImageArrayRotationAnimationFactory()
        $this.animationBehaviorFactory = $animationBehaviorFactory_l
        $totalAngle = [AngleFactory]::getInstance_0().TOTAL_ANGLE
        $imageArray = [ImageToRotationImageArrayUtil]::getInstance_0().generate_3($image, $angleIncrement, $totalAngle)
        $this.allBinaryImageRotationAnimationInfo = [ImageArrayRotationAnimationInfo]::new().jinit_ImageArrayRotationAnimationInfo_5($imageArray, $angleIncrement, $totalAngle, $dx, $dy)
        return $this
    }
    [object] getInstance_1($instanceId) {
        return [AdjustedImageArrayRotationAnimation]::createAdjustedImageArrayRotationAnimationInfo_2($this.allBinaryImageRotationAnimationInfo, $this.animationBehaviorFactory.getOrCreateInstance_0())
        return $null
    }
    [void] setInitialScale_1($scaleProperties) {
    }
}


