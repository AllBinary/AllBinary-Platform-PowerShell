# Generated Code Do Not Modify
# package org.allbinary.animation

class RotationAnimation : IndexedAnimation {
    static [string] $jinterfaces = ' RotationAnimationInterface '
    [object] $frameUtil = $null
    [object] $directionUtil = $null
    [object] $angleInfo = $null
    [object] $circularIndexUtil = $null

    [void] initFields_RotationAnimation() {
        $this.frameUtil = [FrameUtil]::getInstance_0()
        $this.directionUtil = [DirectionUtil]::getInstance_0()
    }
    [object] jinit_RotationAnimation_3($angleInfo_l, $circularIndexUtil_l, $animationBehavior) {
        $this.jinit_IndexedAnimation_1($animationBehavior)
        $this.initFields_RotationAnimation()
        $this.angleInfo = $angleInfo_l
        $this.circularIndexUtil = $circularIndexUtil_l
        return $this
    }
    [void] nextRotationX_0() {
    }
    [void] previousRotationX_0() {
    }
    [void] nextRotation_0() {
        $this.angleInfo.adjustAngle_1($this.circularIndexUtil.next_0())
    }
    [void] previousRotation_0() {
        $this.angleInfo.adjustAngle_1($this.circularIndexUtil.previous_0())
    }
    [void] nextRotationZ_0() {
    }
    [void] previousRotationZ_0() {
    }
    [void] setFrame_1($index) {
        $this.circularIndexUtil.setIndex_1($index)
        $newFrame = $this.circularIndexUtil.getIndex_0()
        $this.angleInfo.adjustAngle_1($newFrame)
    }
    [void] setFrameByDirection_1($direction) {
        $angle = $this.directionUtil.getFrameAngle_1($direction)
        $this.adjustFrameToAngle_1($angle)
    }
    [void] setFrameToAngle_1($angle) {
        $this.adjustFrameToAngle_1($angle)
    }
    [void] adjustFrameToAngle_1($angle) {
        $this.adjustFrame_1($angle.getValue_0())
    }
    [void] adjustFrame_1($angle) {
        $this.setFrame_1($this.frameUtil.getFrameForAngle_2($angle, $this.angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0()))
    }
    [object] getFrame_0() {
        return $this.circularIndexUtil.getIndex_0()
        return $null
    }
    [object] getSize_0() {
        return $this.circularIndexUtil.getSize_0()
        return $null
    }
    [object] getAngleInfoP_0() {
        return $this.angleInfo
        return $null
    }
    [object] toString_0() {
        return [StringMaker]::new().jinit_StringMaker_0().append_1(([IndexedAnimation]$this).toString_0()).append_1('circularIndexUtil: ').append_1($this.circularIndexUtil.toString_0()).append_1('angleInfo: ').append_1($this.angleInfo.toString_0()).toString_0()
        return $null
    }
}


