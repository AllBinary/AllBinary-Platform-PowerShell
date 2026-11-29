# Generated Code Do Not Modify
# package org.allbinary.animation.compound

class SimultaneousCompoundRotationAnimationInterfaceFactory : CompoundAnimationInterfaceFactory {

    [void] initFields_SimultaneousCompoundRotationAnimationInterfaceFactory() {
    }
    [object] jinit_SimultaneousCompoundRotationAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory_l) {
        $this.jinit_CompoundAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory_l)
        $this.initFields_SimultaneousCompoundRotationAnimationInterfaceFactory()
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
        return [SimultaneousCompoundRotationAnimation]::new().jinit_SimultaneousCompoundRotationAnimation_2($animationInterfaceArray, $this.animationBehaviorFactory.getOrCreateInstance_0())
        return $null
    }
}


