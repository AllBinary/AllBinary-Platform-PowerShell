# Generated Code Do Not Modify
# package org.allbinary.animation.compound

class CompoundIndexedAnimationInterfaceFactory : CompoundAnimationInterfaceFactory {

    [void] initFields_CompoundIndexedAnimationInterfaceFactory() {
    }
    [object] jinit_CompoundIndexedAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory_l) {
        $this.jinit_CompoundAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory_l)
        $this.initFields_CompoundIndexedAnimationInterfaceFactory()
        return $this
    }
    [object] createArray_1($size) {
        return [object[]]::new($size)
        return $null
    }
    [object] createAnimation_1($animationArray) {
        return [CompoundIndexedAnimation]::new().jinit_CompoundIndexedAnimation_2($animationArray, $this.animationBehaviorFactory.getOrCreateInstance_0())
        return $null
    }
}


