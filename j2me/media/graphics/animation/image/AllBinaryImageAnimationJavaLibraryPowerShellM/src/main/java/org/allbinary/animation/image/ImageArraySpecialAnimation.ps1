# Generated Code Do Not Modify
# package org.allbinary.animation.image

class ImageArraySpecialAnimation : ImageArrayAnimation {
    static [string] $jinterfaces = ' SpecialAnimationInterface '
    [object] $timeDelayHelper = $null
    [object] $loopCount = 0
    [object] $loopCountTotal = 0

    [void] initFields_ImageArraySpecialAnimation() {
        $this.timeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(270)
        $this.loopCount = 0
        $this.loopCountTotal = 1
    }
    [object] jinit_ImageArraySpecialAnimation_2($imageArray_l, $animationBehavior) {
        $this.jinit_ImageArrayAnimation_2($imageArray_l, $animationBehavior)
        $this.initFields_ImageArraySpecialAnimation()
        $this.reset_0()
        return $this
    }
    [object] getLoopCount_0() {
        return $this.loopCount
        return $null
    }
    [void] setLastFrame_0() {
        $this.circularIndexUtil.setIndex_1([JR]::i32($this.circularIndexUtil.getSize_0() - 1))
    }
    [void] reset_0() {
        $this.setFrame_1([JR]::i32($this.getSize_0() - 1))
        $this.loopCount = 0
    }
    [void] nextFrame_0() {
        if (($this.getFrame_0() -gt 0)) {
            if ($this.timeDelayHelper.isTime_1([GameTickTimeDelayHelperFactory]::getInstance_0().startTime)) {
                $this.previousFrame_0()
                if (($this.getFrame_0() -eq 0)) {
                    $this.loopCount++
                }
            }
        }
    }
    [object] isComplete_0() {
        if ((($this.loopCount -lt $this.loopCountTotal) -or ($this.getFrame_0() -ne 0))) {
            return $false
        } else {
            return $true
        }
        return $null
    }
    [void] paintXY_3($graphics, $x, $y) {
        $x = [JR]::i32([DisplayInfoSingleton]::getInstance_0().getLastHalfWidth_0() - (([int]$this.getImage_1($this.circularIndexUtil.getIndex_0()).getWidth_0() -shr 1)))
        $y = 5
        ([ImageArrayAnimation]$this).paintXY_3($graphics, $x, $y)
    }
}


