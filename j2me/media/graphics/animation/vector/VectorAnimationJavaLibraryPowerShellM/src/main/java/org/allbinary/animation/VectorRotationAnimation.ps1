# Generated Code Do Not Modify
# package org.allbinary.animation

class VectorRotationAnimation : VectorBaseRotationAnimation {

    [void] initFields_VectorRotationAnimation() {
    }
    [object] jinit_VectorRotationAnimation_3($currentPoints_l, $basicColor_l, $animationBehavior) {
        $this.jinit_VectorBaseRotationAnimation_4([AngleInfo]::getInstance_1([JR]::i16(([JR]::idiv([AngleFactory]::getInstance_0().TOTAL_ANGLE, $currentPoints_l.Length)))), $currentPoints_l, $basicColor_l, $animationBehavior)
        $this.initFields_VectorRotationAnimation()
        $this.angleInfo.adjustAngle_1($this.getFrame_0())
        return $this
    }
    [void] setFrameByDirection_1($direction) {
        $angle = $this.directionUtil.getFrameAngle_1($direction)
        $this.adjustFrameToAngle_1($angle)
    }
    [void] setFrameToAngle_1($angle) {
        $this.adjustFrameToAngle_1($angle)
    }
    [void] setFrame_1($index) {
        ([VectorBaseRotationAnimation]$this).setFrame_1($index)
        $this.angleInfo.adjustAngle_1($this.getFrame_0())
    }
    [void] adjustFrame_1($newAngle) {
        $this.setFrame_1($this.frameUtil.getFrameForAngle_2($newAngle, $this.angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0()))
    }
    [void] adjustFrameToAngle_1($newAngle) {
        $this.adjustFrame_1($newAngle.getValue_0())
    }
}


