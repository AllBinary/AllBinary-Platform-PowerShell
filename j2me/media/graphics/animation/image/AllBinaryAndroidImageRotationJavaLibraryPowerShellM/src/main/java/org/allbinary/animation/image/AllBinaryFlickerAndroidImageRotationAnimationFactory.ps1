# Generated Code Do Not Modify
# package org.allbinary.animation.image

class AllBinaryFlickerAndroidImageRotationAnimationFactory : JObject {
    static [string] $jinterfaces = ' AnimationInterfaceFactoryInterface '
    [object] $image = $null
    [object] $angleIncrement = 0
    [object] $animationBehaviorFactory = $null

    [void] initFields_AllBinaryFlickerAndroidImageRotationAnimationFactory() {
        $this.image = [NullImage]::NULL_IMAGE
    }
    [object] jinit_AllBinaryFlickerAndroidImageRotationAnimationFactory_5($image_l, $width, $height, $angleIncrement_l, $animationBehaviorFactory_l) {
        $this.jinit_JObject_0()
        $this.initFields_AllBinaryFlickerAndroidImageRotationAnimationFactory()
        $this.setImage_1($image_l)
        $this.angleIncrement = $angleIncrement_l
        $this.animationBehaviorFactory = $animationBehaviorFactory_l
        return $this
    }
    [object] getInstance_1($instanceId) {
        $image_l = [ImageCopyUtil]::getInstance_0().createImage_1($this.getImage_0())
        return [AllBinaryFlickerAndroidImageRotationAnimation]::new().jinit_AllBinaryFlickerAndroidImageRotationAnimation_5($this.getImage_0(), $image_l, [AngleInfo]::getInstance_1($this.angleIncrement), [AngleFactory]::getInstance_0().TOTAL_ANGLE, $this.animationBehaviorFactory.getOrCreateInstance_0())
        return $null
    }
    [object] getAngleIncrement_0() {
        return $this.angleIncrement
        return $null
    }
    [void] setImage_1($image_l) {
        $this.image = $image_l
    }
    [object] getImage_0() {
        return $this.image
        return $null
    }
    [void] setInitialScale_1($scaleProperties) {
    }
}


