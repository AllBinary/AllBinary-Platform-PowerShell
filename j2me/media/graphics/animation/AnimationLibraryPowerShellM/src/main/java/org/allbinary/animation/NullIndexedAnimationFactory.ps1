# Generated Code Do Not Modify
# package org.allbinary.animation

class NullIndexedAnimationFactory : JObject {
    static [string] $jinterfaces = ' AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface '
    [object] $NULL_ANIMATION = $null
    static [object] $NULL_INDEXED_ANIMATION_ARRAY = $null
    static [object] $NULL_INDEXED_ANIMATION_FACTORY = $null

    static NullIndexedAnimationFactory() {
        [NullIndexedAnimationFactory]::NULL_INDEXED_ANIMATION_ARRAY = [object[]]::new(0)
        [NullIndexedAnimationFactory]::NULL_INDEXED_ANIMATION_FACTORY = [NullIndexedAnimationFactory]::new().jinit_NullIndexedAnimationFactory_0()
    }

    [void] initFields_NullIndexedAnimationFactory() {
        $this.NULL_ANIMATION = [NullIndexedAnimationInner]::new().jinit_NullIndexedAnimationInner_0()
    }
    [object] jinit_NullIndexedAnimationFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullIndexedAnimationFactory()
        return $this
    }
    static [object] getFactoryInstance_0() {
        return [NullIndexedAnimationFactory]::NULL_INDEXED_ANIMATION_FACTORY
        return $null
    }
    [object] getInstance_1($instanceId) {
        return $this.NULL_ANIMATION
        return $null
    }
    [object] getInstanceAnimation_1($animationInterface) {
        return $this.NULL_ANIMATION
        return $null
    }
    [void] setInitialScale_1($scaleProperties) {
    }
}


