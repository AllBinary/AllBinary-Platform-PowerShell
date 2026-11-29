# Generated Code Do Not Modify
# package org.allbinary.animation

class IndexedAnimation : Animation {
    static [string] $jinterfaces = ' IndexedAnimationInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $animationBehaviorP = $null

    [void] initFields_IndexedAnimation() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_IndexedAnimation_1($animationBehavior) {
        $this.jinit_Animation_0()
        $this.initFields_IndexedAnimation()
        $this.animationBehaviorP = $animationBehavior
        return $this
    }
    [object] getAnimationBehavior_0() {
        return $this.animationBehaviorP
        return $null
    }
    [void] reset_0() {
        $this.animationBehaviorP.reset_0()
        $this.setFrame_1(0)
    }
    [void] setFrame_1($index) {
    }
    [object] getFrame_0() {
        return 0
        return $null
    }
    [object] getAnimationSize_0() {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
        return $null
    }
    [object] getSize_0() {
        return 0
        return $null
    }
    [void] previousFrame_0() {
    }
    [object] isLastFrame_0() {
        if (($this.getFrame_0() -eq [JR]::i32($this.getSize_0() - 1))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] setSequence_1($sequence) {
    }
    [object] getSequence_0() {
        return [PrimitiveIntUtil]::getArrayInstance_0()
        return $null
    }
    [void] setState_1($indexedAnimation) {
        $this.setFrame_1($indexedAnimation.getFrame_0())
        $this.setDx_1($indexedAnimation.getDx_0())
        $this.setDy_1($indexedAnimation.getDy_0())
    }
    [object] getWidth_0() {
        return 0
        return $null
    }
    [object] getHeight_0() {
        return 0
        return $null
    }
}


