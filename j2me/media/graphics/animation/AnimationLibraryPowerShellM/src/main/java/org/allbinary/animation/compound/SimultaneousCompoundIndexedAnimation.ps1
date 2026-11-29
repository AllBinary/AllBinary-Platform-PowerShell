# Generated Code Do Not Modify
# package org.allbinary.animation.compound

class SimultaneousCompoundIndexedAnimation : IndexedAnimation {
    [object] $animationInterfaceArray = $null

    [void] initFields_SimultaneousCompoundIndexedAnimation() {
    }
    [object] jinit_SimultaneousCompoundIndexedAnimation_2($animationInterfaceArray_l, $animationBehavior) {
        $this.jinit_IndexedAnimation_1($animationBehavior)
        $this.initFields_SimultaneousCompoundIndexedAnimation()
        $this.animationInterfaceArray = $animationInterfaceArray_l
        return $this
    }
    [void] setFrame_1($frameIndex) {
        $indexedAnimation = $null
        $index = $this.animationInterfaceArray.Length
        for (; ((--$index) -ge 0); ) {
            $indexedAnimation = $this.animationInterfaceArray[$index]
            $indexedAnimation.setFrame_1($frameIndex)
        }
    }
    [object] getFrame_0() {
        $indexedAnimation = $this.animationInterfaceArray[0]
        return $indexedAnimation.getFrame_0()
        return $null
    }
    [object] getSize_0() {
        $indexedAnimation = $this.animationInterfaceArray[0]
        return $indexedAnimation.getSize_0()
        return $null
    }
    [void] previousFrame_0() {
        $indexedAnimation = $null
        $index = $this.animationInterfaceArray.Length
        for (; ((--$index) -ge 0); ) {
            $indexedAnimation = $this.animationInterfaceArray[$index]
            $indexedAnimation.previousFrame_0()
        }
    }
    [void] setSequence_1($sequence) {
    }
    [object] getSequence_0() {
        return [PrimitiveIntUtil]::getArrayInstance_0()
        return $null
    }
    [void] nextFrame_0() {
        $index = $this.animationInterfaceArray.Length
        for (; ((--$index) -ge 0); ) {
            $this.animationInterfaceArray[$index].nextFrame_0()
        }
    }
    [void] paintXY_3($graphics, $x, $y) {
        $size = $this.animationInterfaceArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.animationInterfaceArray[$index].paintXY_3($graphics, $x, $y)
        }
    }
    [void] paintThreedXYZ_4($graphics, $x, $y, $z) {
        $size = $this.animationInterfaceArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.animationInterfaceArray[$index].paintThreedXYZ_4($graphics, $x, $y, $z)
        }
    }
    [object] getAnimationInterfaceArray_0() {
        return $this.animationInterfaceArray
        return $null
    }
    [void] setAnimationInterfaceArray_1($animationInterfaceArray_l) {
        $this.animationInterfaceArray = $animationInterfaceArray_l
    }
}


