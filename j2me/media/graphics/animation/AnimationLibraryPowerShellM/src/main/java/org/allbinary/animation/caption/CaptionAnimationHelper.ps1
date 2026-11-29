# Generated Code Do Not Modify
# package org.allbinary.animation.caption

class CaptionAnimationHelper : CaptionAnimationHelperBase {
    [object] $timeHelper = $null
    [object] $textAnimation = $null
    [object] $captionAnimation = $null
    [object] $animation = $null

    [void] initFields_CaptionAnimationHelper() {
        $this.timeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(620)
        $this.textAnimation = [TextAnimation]::new().jinit_TextAnimation_2([StringUtil]::getInstance_0().EMPTY_STRING, [AnimationBehavior]::getInstance_0())
        $this.animation = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
    }
    [object] jinit_CaptionAnimationHelper_5($captionAnimation_l, $captionDx, $captionDy, $dx, $dy) {
        $this.jinit_CaptionAnimationHelperBase_0()
        $this.initFields_CaptionAnimationHelper()
        $this.captionAnimation = [CaptionAnimation]::new().jinit_CaptionAnimation_6($captionAnimation_l, $this.textAnimation, $captionDx, $captionDy, $dx, $dy)
        return $this
    }
    [object] isShowing_0() {
        if (([JR]::eq($this.animation, $this.captionAnimation))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] tick_0() {
        if ($this.timeHelper.isTime_1([GameTickTimeDelayHelperFactory]::getInstance_0().startTime)) {
            $this.animation = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
        }
    }
    [void] update_2($message, $basicColor_l) {
        $this.textAnimation.setBasicColorP_1($basicColor_l)
        $this.textAnimation.setText_1($message)
        $this.animation = $this.captionAnimation
        $this.timeHelper.setStartTimeTNT_0()
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.animation.paintXY_3($graphics, $x, $y)
    }
}


