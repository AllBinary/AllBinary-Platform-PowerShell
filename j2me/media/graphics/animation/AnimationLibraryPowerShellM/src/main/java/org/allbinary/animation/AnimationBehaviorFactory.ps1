# Generated Code Do Not Modify
# package org.allbinary.animation

class AnimationBehaviorFactory : JObject {
    static [object] $instance = $null

    static AnimationBehaviorFactory() {
        [AnimationBehaviorFactory]::instance = [AnimationBehaviorFactory]::new().jinit_AnimationBehaviorFactory_0()
    }

    [void] initFields_AnimationBehaviorFactory() {
    }

    [object] jinit_AnimationBehaviorFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AnimationBehaviorFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [AnimationBehaviorFactory]::instance
        return $null
    }
    [object] getOrCreateInstance_0() {
        return [AnimationBehavior]::getInstance_0()
        return $null
    }
}


