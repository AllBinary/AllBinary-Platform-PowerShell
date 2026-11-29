# Generated Code Do Not Modify
# package org.allbinary.animation.compound

class CompoundRotationAnimationInterfaceFactory : CompoundAnimationInterfaceFactory {

    [void] initFields_CompoundRotationAnimationInterfaceFactory() {
    }
    [object] jinit_CompoundRotationAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory_l) {
        $this.jinit_CompoundAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory_l)
        $this.initFields_CompoundRotationAnimationInterfaceFactory()
        if (([JR]::eq($animationBehaviorFactory_l, [AnimationBehaviorFactory]::getInstance_0()))) {
            [ForcedLogUtil]::log_2('Using default AnimationBehaviorFactory with IndexedAnimationFactory', $this)
        }
        return $this
    }
    [object] createArray_1($size) {
        return [object[]]::new($size)
        return $null
    }
    [object] createAnimation_1($animationInterfaceArray) {
        return [CompoundRotationAnimation]::new().jinit_CompoundRotationAnimation_2($animationInterfaceArray, $this.animationBehaviorFactory.getOrCreateInstance_0())
        return $null
    }
}


