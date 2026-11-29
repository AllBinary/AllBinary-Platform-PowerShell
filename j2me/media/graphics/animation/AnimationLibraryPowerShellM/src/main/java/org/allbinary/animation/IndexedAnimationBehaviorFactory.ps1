# Generated Code Do Not Modify
# package org.allbinary.animation

class IndexedAnimationBehaviorFactory : AnimationBehaviorFactory {
    [object] $frameDelayTime = 0L
    [object] $loopTotal = 0

    [void] initFields_IndexedAnimationBehaviorFactory() {
    }
    [object] jinit_IndexedAnimationBehaviorFactory_2($loopTotal_l, $frameDelayTime_l) {
        $this.jinit_AnimationBehaviorFactory_0()
        $this.initFields_IndexedAnimationBehaviorFactory()
        $this.loopTotal = $loopTotal_l
        $this.frameDelayTime = $frameDelayTime_l
        return $this
    }
    [object] getOrCreateInstance_0() {
        return [IndexedAnimationBehavior]::new().jinit_IndexedAnimationBehavior_2($this.loopTotal, $this.frameDelayTime)
        return $null
    }
}


