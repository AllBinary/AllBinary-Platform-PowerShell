# Generated Code Do Not Modify
# package org.allbinary.animation.compound

class SimultaneousCompoundRotationAnimation : RotationAnimation {
    [object] $animationInterfaceArray = $null

    [void] initFields_SimultaneousCompoundRotationAnimation() {
    }
    [object] jinit_SimultaneousCompoundRotationAnimation_2($animationInterfaceArray_l, $animationBehavior) {
        $this.jinit_RotationAnimation_3([AngleInfo]::getInstance_1([AngleFactory]::getInstance_0().QUARTER_TOTAL_ANGLE), [CircularIndexUtil]::createInstance_1(4), $animationBehavior)
        $this.initFields_SimultaneousCompoundRotationAnimation()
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
    [void] previousRotation_0() {
        $index = $this.animationInterfaceArray.Length
        for (; ((--$index) -ge 0); ) {
            $this.animationInterfaceArray[$index].previousRotation_0()
        }
    }
    [void] nextRotation_0() {
        $index = $this.animationInterfaceArray.Length
        for (; ((--$index) -ge 0); ) {
            $this.animationInterfaceArray[$index].nextRotation_0()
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
    [void] setFrameByDirection_1($direction) {
        $index = $this.animationInterfaceArray.Length
        for (; ((--$index) -ge 0); ) {
            $this.animationInterfaceArray[$index].setFrameByDirection_1($direction)
        }
    }
    [void] setFrameToAngle_1($angle) {
        $index = $this.animationInterfaceArray.Length
        for (; ((--$index) -ge 0); ) {
            $this.animationInterfaceArray[$index].setFrameToAngle_1($angle)
        }
    }
    [void] adjustFrameToAngle_1($newAngle) {
        $this.adjustFrame_1($newAngle.getValue_0())
    }
    [void] adjustFrame_1($angle) {
        $index = $this.animationInterfaceArray.Length
        for (; ((--$index) -ge 0); ) {
            $this.animationInterfaceArray[$index].adjustFrame_1($angle)
        }
    }
    [object] getAngleInfoP_0() {
        return $this.animationInterfaceArray[0].getAngleInfoP_0()
        return $null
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


