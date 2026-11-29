# Generated Code Do Not Modify
# package org.allbinary.animation.compound

class AutoCompoundRotationAnimation : RotationAnimation {
    static [string] $jinterfaces = ' CompoundAnimationInterface '
    [object] $animationInterfaceArray = $null

    [void] initFields_AutoCompoundRotationAnimation() {
    }
    [object] jinit_AutoCompoundRotationAnimation_2($animationInterfaceArray_l, $animationBehavior) {
        $this.jinit_RotationAnimation_3([AngleInfo]::getInstance_1([AngleFactory]::getInstance_0().QUARTER_TOTAL_ANGLE), [CircularIndexUtil]::createInstance_1(4), $animationBehavior)
        $this.initFields_AutoCompoundRotationAnimation()
        $this.animationInterfaceArray = $animationInterfaceArray_l
        $this.circularIndexUtil = [CircularIndexUtil]::createInstance_1($this.animationInterfaceArray.Length)
        return $this
    }
    [void] setFrame_1($index) {
        $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()].setFrame_1($index)
    }
    [object] getFrame_0() {
        return $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()].getFrame_0()
        return $null
    }
    [object] getAnimationSize_0() {
        return $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()].getAnimationSize_0()
        return $null
    }
    [object] getSize_0() {
        return $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()].getSize_0()
        return $null
    }
    [void] previousFrame_0() {
        $this.circularIndexUtil.previous_0()
        $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()].previousFrame_0()
    }
    [void] nextFrame_0() {
        $this.circularIndexUtil.next_0()
        $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()].nextFrame_0()
    }
    [void] previousRotation_0() {
        $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()].previousRotation_0()
    }
    [void] nextRotation_0() {
        $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()].nextRotation_0()
    }
    [void] setSequence_1($sequence) {
    }
    [object] getSequence_0() {
        return [PrimitiveIntUtil]::getArrayInstance_0()
        return $null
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
    [void] setFrameByDirection_1($direction) {
        $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()].setFrameByDirection_1($direction)
    }
    [void] setFrameToAngle_1($angle) {
        $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()].setFrameToAngle_1($angle)
    }
    [void] adjustFrameToAngle_1($newAngle) {
        $this.adjustFrame_1($newAngle.getValue_0())
    }
    [void] adjustFrame_1($angle) {
        $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()].adjustFrame_1($angle)
    }
    [object] getAngleInfoP_0() {
        return $this.animationInterfaceArray[$this.circularIndexUtil.getIndex_0()].getAngleInfoP_0()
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


