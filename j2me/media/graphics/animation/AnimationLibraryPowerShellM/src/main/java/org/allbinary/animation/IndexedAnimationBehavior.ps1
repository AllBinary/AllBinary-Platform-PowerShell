# Generated Code Do Not Modify
# package org.allbinary.animation

class IndexedAnimationBehavior : AnimationBehavior {
    [object] $frameDelayTime = 0L
    [object] $loopTotal = 0
    [object] $elapsedTime = 0L
    [object] $loopIndex = 0

    [void] initFields_IndexedAnimationBehavior() {
    }
    [object] jinit_IndexedAnimationBehavior_2($loopTotal_l, $frameDelayTime_l) {
        $this.jinit_AnimationBehavior_0()
        $this.initFields_IndexedAnimationBehavior()
        $this.loopTotal = $loopTotal_l
        $this.frameDelayTime = $frameDelayTime_l
        return $this
    }
    [void] reset_0() {
        $this.loopIndex = 0
    }
}


