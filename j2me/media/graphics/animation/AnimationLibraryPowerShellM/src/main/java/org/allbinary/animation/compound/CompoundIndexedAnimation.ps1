# Generated Code Do Not Modify
# package org.allbinary.animation.compound

class CompoundIndexedAnimation : IndexedAnimation {
    static [string] $jinterfaces = ' CompoundAnimationInterface '
    [object] $circularIndexUtil = $null
    [object] $animationInterfaceArray = $null

    [void] initFields_CompoundIndexedAnimation() {
    }
    [object] jinit_CompoundIndexedAnimation_2($animationInterfaceArray_l, $animationBehavior) {
        $this.jinit_IndexedAnimation_1($animationBehavior)
        $this.initFields_CompoundIndexedAnimation()
        $this.animationInterfaceArray = $animationInterfaceArray_l
        $this.circularIndexUtil = [CircularIndexUtil]::createInstance_1($this.animationInterfaceArray.Length)
        return $this
    }
    [void] setFrame_1($index) {
        $indexedAnimation = $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()]
        $indexedAnimation.setFrame_1($index)
    }
    [object] getFrame_0() {
        $indexedAnimation = $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()]
        return $indexedAnimation.getFrame_0()
        return $null
    }
    [object] getSize_0() {
        $indexedAnimation = $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()]
        return $indexedAnimation.getSize_0()
        return $null
    }
    [void] previousFrame_0() {
        $indexedAnimation = $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()]
        $indexedAnimation.previousFrame_0()
    }
    [void] setSequence_1($sequence) {
    }
    [object] getSequence_0() {
        return [PrimitiveIntUtil]::getArrayInstance_0()
        return $null
    }
    [void] nextFrame_0() {
        $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()].nextFrame_0()
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()].paintXY_3($graphics, $x, $y)
    }
    [void] paintThreedXYZ_4($graphics, $x, $y, $z) {
        $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()].paintThreedXYZ_4($graphics, $x, $y, $z)
    }
    [object] getCurrentAnimation_0() {
        return $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()]
        return $null
    }
    [void] nextAnimation_0() {
        $frame = $this.getFrame_0()
        $this.circularIndexUtil.next_0()
        $this.setFrame_1($frame)
    }
    [void] previousAnimation_0() {
        $frame = $this.getFrame_0()
        $this.circularIndexUtil.previous_0()
        $this.setFrame_1($frame)
    }
    [void] setAnimation_1($index) {
        $frame = $this.getFrame_0()
        $this.circularIndexUtil.setIndex_1($index)
        $this.setFrame_1($frame)
    }
    [object] getAnimationInterfaceArray_0() {
        return $this.animationInterfaceArray
        return $null
    }
    [void] setAnimationInterfaceArray_1($animationInterfaceArray_l) {
        $this.animationInterfaceArray = $animationInterfaceArray_l
    }
    [void] set_1($gl) {
        $index = $this.animationInterfaceArray.Length
        for (; ((--$index) -ge 0); ) {
            $this.animationInterfaceArray[$index].set_1($gl)
        }
    }
}


