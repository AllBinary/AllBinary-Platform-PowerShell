# Generated Code Do Not Modify
# package org.allbinary.animation.image

class LazyImageRotationAnimationFactory : JObject {
    static [string] $jinterfaces = ' AnimationInterfaceFactoryInterface '
    [object] $layoutIndex = 0
    [object] $animationInterfaceFactoryInterface = $null
    [object] $scaleProperties = $null

    [void] initFields_LazyImageRotationAnimationFactory() {
        $this.scaleProperties = [ScaleProperties]::instance
    }
    [object] jinit_LazyImageRotationAnimationFactory_3($layoutIndex_l, $associatedLazyAnimationId, $animationInterfaceFactoryInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_LazyImageRotationAnimationFactory()
        $this.layoutIndex = $layoutIndex_l
        $this.animationInterfaceFactoryInterface = $animationInterfaceFactoryInterface_l
        [ImageCacheFactory]::getInstance_0().hasAnyLazyAnimationFactories = $true
        if (([JR]::eq($this.animationInterfaceFactoryInterface.animationBehaviorFactory, [AnimationBehaviorFactory]::getInstance_0()))) {
            [ForcedLogUtil]::log_2('Using default AnimationBehaviorFactory with IndexedAnimationFactory', $this)
        }
        return $this
    }
    [object] getInstance_1($instanceId) {
        if ($this.animationInterfaceFactoryInterface.getImage_0().isReady_0()) {
            $this.animationInterfaceFactoryInterface.setInitialScale_1($this.scaleProperties)
            return $this.animationInterfaceFactoryInterface.getInstance_1($instanceId)
        } else {
            return [LazyImageRotationAnimation]::new().jinit_LazyImageRotationAnimation_5($this.layoutIndex, $instanceId, $this.scaleProperties, $this.animationInterfaceFactoryInterface, $this.animationInterfaceFactoryInterface.animationBehaviorFactory.getOrCreateInstance_0())
        }
        return $null
    }
    [void] setInitialScale_1($scaleProperties_l) {
        $this.scaleProperties = $scaleProperties_l
    }
}


