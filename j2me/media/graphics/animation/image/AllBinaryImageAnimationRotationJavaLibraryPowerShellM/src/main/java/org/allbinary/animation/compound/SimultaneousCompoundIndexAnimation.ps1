# Generated Code Do Not Modify
# package org.allbinary.animation.compound

class SimultaneousCompoundIndexAnimation : IndexedAnimation {
    [object] $animationInterfaceArray = $null

    [void] initFields_SimultaneousCompoundIndexAnimation() {
    }
    [object] jinit_SimultaneousCompoundIndexAnimation_2($animationInterfaceArray_l, $animationBehavior) {
        $this.jinit_IndexedAnimation_1($animationBehavior)
        $this.initFields_SimultaneousCompoundIndexAnimation()
        $this.animationInterfaceArray = $animationInterfaceArray_l
        return $this
    }
    [void] setFrame_1($frameIndex) {
        $index = $this.animationInterfaceArray.Length
        for (; ((--$index) -ge 0); ) {
            $this.animationInterfaceArray[$index].setFrame_1($frameIndex)
        }
    }
    [object] getFrame_0() {
        return $this.animationInterfaceArray[0].getFrame_0()
        return $null
    }
    [object] getAnimationSize_0() {
        return $this.animationInterfaceArray[0].getAnimationSize_0()
        return $null
    }
    [object] getSize_0() {
        return $this.animationInterfaceArray[0].getSize_0()
        return $null
    }
    [void] previousFrame_0() {
        $index = $this.animationInterfaceArray.Length
        for (; ((--$index) -ge 0); ) {
            $this.animationInterfaceArray[$index].previousFrame_0()
        }
    }
    [void] nextFrame_0() {
        $index = $this.animationInterfaceArray.Length
        for (; ((--$index) -ge 0); ) {
            $this.animationInterfaceArray[$index].nextFrame_0()
        }
    }
    [void] setSequence_1($sequence) {
    }
    [object] getSequence_0() {
        return [PrimitiveIntUtil]::getArrayInstance_0()
        return $null
    }
    [void] paintXY_3($graphics, $x, $y) {
        $index = $this.animationInterfaceArray.Length
        for (; ((--$index) -ge 0); ) {
            $this.animationInterfaceArray[$index].paintXY_3($graphics, $x, $y)
        }
    }
    [void] paintThreedXYZ_4($graphics, $x, $y, $z) {
        $index = $this.animationInterfaceArray.Length
        for (; ((--$index) -ge 0); ) {
            $this.animationInterfaceArray[$index].paintThreedXYZ_4($graphics, $x, $y, $z)
        }
    }
    [void] set_1($gl) {
        $index = $this.animationInterfaceArray.Length
        for (; ((--$index) -ge 0); ) {
            $this.animationInterfaceArray[$index].set_1($gl)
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


