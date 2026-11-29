# Generated Code Do Not Modify
# package org.allbinary.animation.special

class SpecialAnimation : IndexedAnimation {
    static [string] $jinterfaces = ' SpecialAnimationInterface '
    static [object] $NULL_SPECIAL_ANIMATION = $null

    static SpecialAnimation() {
        [SpecialAnimation]::NULL_SPECIAL_ANIMATION = [SpecialAnimation]::new().jinit_SpecialAnimation_1([IndexedAnimationBehavior]::new().jinit_IndexedAnimationBehavior_2(1, 250))
    }

    [void] initFields_SpecialAnimation() {
    }
    static [object] getInstance_0() {
        return [SpecialAnimation]::NULL_SPECIAL_ANIMATION
        return $null
    }
    [object] jinit_SpecialAnimation_1($animationBehavior) {
        $this.jinit_IndexedAnimation_1($animationBehavior)
        $this.initFields_SpecialAnimation()
        return $this
    }
    [void] nextFrame_0() {
        $indexedAnimationBehavior = ($this.animationBehaviorP)
        $indexedAnimationBehavior.loopIndex++
    }
    [void] setLastFrame_0() {
    }
    [object] isComplete_0() {
        return $false
        return $null
    }
    [void] open_0() {
    }
    [void] close_0() {
    }
    [void] process_0() {
    }
}


