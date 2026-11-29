# Generated Code Do Not Modify
# package org.allbinary.animation.compound

class AutoCompoundRotationAnimationInterfaceFactory : CompoundAnimationInterfaceFactory {

    [void] initFields_AutoCompoundRotationAnimationInterfaceFactory() {
    }
    [object] jinit_AutoCompoundRotationAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory_l) {
        $this.jinit_CompoundAnimationInterfaceFactory_2($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory_l)
        $this.initFields_AutoCompoundRotationAnimationInterfaceFactory()
        return $this
    }
    [object] createArray_1($size) {
        return [object[]]::new($size)
        return $null
    }
    [object] createAnimation_1($animationInterfaceArray) {
        return [AutoCompoundRotationAnimation]::new().jinit_AutoCompoundRotationAnimation_2($animationInterfaceArray, $this.animationBehaviorFactory.getOrCreateInstance_0())
        return $null
    }
}


