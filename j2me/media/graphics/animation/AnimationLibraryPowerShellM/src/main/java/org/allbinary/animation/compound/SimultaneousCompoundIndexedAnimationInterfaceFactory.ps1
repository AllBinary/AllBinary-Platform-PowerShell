# Generated Code Do Not Modify
# package org.allbinary.animation.compound

class SimultaneousCompoundIndexedAnimationInterfaceFactory : CompoundAnimationInterfaceFactory {

    [void] initFields_SimultaneousCompoundIndexedAnimationInterfaceFactory() {
    }
    [object] jinit_SimultaneousCompoundIndexedAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory_l) {
        $this.jinit_CompoundAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory_l)
        $this.initFields_SimultaneousCompoundIndexedAnimationInterfaceFactory()
        return $this
    }
    [object] createArray_1($size) {
        return [object[]]::new($size)
        return $null
    }
    [object] createAnimation_1($animationArray) {
        return [SimultaneousCompoundIndexedAnimation]::new().jinit_SimultaneousCompoundIndexedAnimation_2($animationArray, $this.animationBehaviorFactory.getOrCreateInstance_0())
        return $null
    }
}


