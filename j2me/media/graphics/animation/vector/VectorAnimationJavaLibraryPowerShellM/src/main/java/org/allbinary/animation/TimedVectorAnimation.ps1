# Generated Code Do Not Modify
# package org.allbinary.animation

class TimedVectorAnimation : VectorAnimation {
    [object] $timeElapsedHelper = $null

    [void] initFields_TimedVectorAnimation() {
        $this.timeElapsedHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(200)
    }
    [object] jinit_TimedVectorAnimation_3($currentPoints_l, $basicColor_l, $animationBehavior) {
        $this.jinit_VectorAnimation_3($currentPoints_l, $basicColor_l, $animationBehavior)
        $this.initFields_TimedVectorAnimation()
        return $this
    }
    [void] nextFrame_0() {
        if ($this.timeElapsedHelper.isTime_1([GameTickTimeDelayHelperFactory]::getInstance_0().startTime)) {
            ([VectorAnimation]$this).nextFrame_0()
        }
    }
}


