# Generated Code Do Not Modify
# package org.allbinary.animation

class NullAnimationFactory : JObject {
    static [string] $jinterfaces = ' AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface '
    [object] $NULL_ANIMATION = $null
    [object] $EMPTY_ARRAY = $null
    static [object] $NULL_NOT_FOR_USE_ANIMATION_FACTORY = $null
    static [object] $NULL_ANIMATION_FACTORY = $null

    static NullAnimationFactory() {
        [NullAnimationFactory]::NULL_NOT_FOR_USE_ANIMATION_FACTORY = [NullAnimationFactory]::new().jinit_NullAnimationFactory_0()
        [NullAnimationFactory]::NULL_ANIMATION_FACTORY = [NullAnimationFactory]::new().jinit_NullAnimationFactory_0()
    }

    [void] initFields_NullAnimationFactory() {
        $this.NULL_ANIMATION = [NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1]::new().jinit_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1_0()
        $this.EMPTY_ARRAY = [object[]]::new(0)
    }
    [object] jinit_NullAnimationFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullAnimationFactory()
        return $this
    }
    static [object] getFactoryInstance_0() {
        return [NullAnimationFactory]::NULL_ANIMATION_FACTORY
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

class NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1 : Animation {

    [void] initFields_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1() {
    }
        [object] jinit_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1_0() {
            $this.jinit_Animation_0()
            $this.initFields_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1()
            return $this
        }
        [void] paintXY_3($graphics, $x, $y) {
        }
}


