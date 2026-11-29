# Generated Code Do Not Modify
# package org.allbinary.animation

class NullRotationAnimationFactory : JObject {
    static [string] $jinterfaces = ' AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface '
    [object] $NULL_ROTATION_ANIMATION_ARRAY = $null
    [object] $NULL_ANIMATION = $null
    static [object] $NULL_ROTATION_ANIMATION_FACTORY = $null

    static NullRotationAnimationFactory() {
        [NullRotationAnimationFactory]::NULL_ROTATION_ANIMATION_FACTORY = [NullRotationAnimationFactory]::new().jinit_NullRotationAnimationFactory_0()
    }

    [void] initFields_NullRotationAnimationFactory() {
        $this.NULL_ROTATION_ANIMATION_ARRAY = [object[]]::new(0)
        $this.NULL_ANIMATION = [NullRotationAnimation2]::new().jinit_NullRotationAnimation2_0()
    }
    [object] jinit_NullRotationAnimationFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullRotationAnimationFactory()
        return $this
    }
    static [object] getFactoryInstance_0() {
        return [NullRotationAnimationFactory]::NULL_ROTATION_ANIMATION_FACTORY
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


