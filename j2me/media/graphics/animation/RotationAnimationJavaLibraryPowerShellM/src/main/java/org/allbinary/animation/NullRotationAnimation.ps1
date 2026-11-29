# Generated Code Do Not Modify
# package org.allbinary.animation

class NullRotationAnimation : RotationAnimation {

    [void] initFields_NullRotationAnimation() {
    }
    static [object] createTotalAngle_3($angleInfo_l, $totalAngle, $animationBehavior) {
        return [NullRotationAnimation]::new().jinit_NullRotationAnimation_3($angleInfo_l, [CircularIndexUtil]::createInstance_1([JR]::idiv($totalAngle, $angleInfo_l.getAngleIncrementInfo_0().getAngleIncrement_0())), $animationBehavior)
        return $null
    }
    static [object] createQuarter_1($animationBehavior) {
        return [NullRotationAnimation]::new().jinit_NullRotationAnimation_3([AngleInfo]::getInstance_1([AngleFactory]::getInstance_0().QUARTER_TOTAL_ANGLE), [CircularIndexUtil]::createInstance_1(4), $animationBehavior)
        return $null
    }
    [object] jinit_NullRotationAnimation_3($angleInfo_l, $circularIndexUtil_l, $animationBehavior) {
        $this.jinit_RotationAnimation_3($angleInfo_l, $circularIndexUtil_l, $animationBehavior)
        $this.initFields_NullRotationAnimation()
        return $this
    }
    [object] getAnimationSize_0() {
        return 0
        return $null
    }
}


