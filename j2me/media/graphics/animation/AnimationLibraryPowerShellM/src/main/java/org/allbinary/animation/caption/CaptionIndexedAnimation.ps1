# Generated Code Do Not Modify
# package org.allbinary.animation.caption

class CaptionIndexedAnimation : IndexedAnimation {
    [object] $animationInterface = $null
    [object] $movieIndexedAnimationInterface = $null
    [object] $captionDx = 0
    [object] $captionDy = 0
    [object] $dx = 0
    [object] $dy = 0
    [object] $time = 0
    [object] $END_EVENT = $null
    [object] $timeDelayHelper = $null
    [object] $player = $null

    [void] initFields_CaptionIndexedAnimation() {
    }
    [object] jinit_CaptionIndexedAnimation_9($animationInterface_l, $movieIndexedAnimationInterface_l, $player_l, $captionDx_l, $captionDy_l, $dx_l, $dy_l, $time_l, $animationBehavior) {
        $this.jinit_IndexedAnimation_1($animationBehavior)
        $this.initFields_CaptionIndexedAnimation()
        $this.animationInterface = $animationInterface_l
        $this.movieIndexedAnimationInterface = $movieIndexedAnimationInterface_l
        $this.captionDx = $captionDx_l
        $this.captionDy = $captionDy_l
        $this.dx = $dx_l
        $this.dy = $dy_l
        $this.time = $time_l
        $this.END_EVENT = [AllBinaryEventObject]::new().jinit_AllBinaryEventObject_1($this)
        $timePerFrame = [JR]::idiv($this.time, $this.getSize_0())
        $this.timeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1($timePerFrame)
        $this.player = $player_l
        $this.player.start_0()
        return $this
    }
    [void] nextFrame_0() {
        if ($this.timeDelayHelper.isTime_1([GameTickTimeDelayHelperFactory]::getInstance_0().startTime)) {
            $this.movieIndexedAnimationInterface.nextFrame_0()
        }
        if ($this.isLastFrame_0()) {
            [AnimationEventHandler]::getInstance_0().fireEvent_1($this.END_EVENT)
        }
    }
    [object] isLastFrame_0() {
        if (([JR]::eq($this.movieIndexedAnimationInterface.getFrame_0(), [JR]::i32($this.getSize_0() - 1)))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] previousFrame_0() {
        $this.movieIndexedAnimationInterface.previousFrame_0()
    }
    [void] setFrame_1($index) {
        $this.movieIndexedAnimationInterface.setFrame_1($index)
    }
    [object] getFrame_0() {
        return $this.movieIndexedAnimationInterface.getFrame_0()
        return $null
    }
    [object] getSize_0() {
        return $this.movieIndexedAnimationInterface.getSize_0()
        return $null
    }
    [void] setSequence_1($sequence) {
    }
    [object] getSequence_0() {
        return [PrimitiveIntUtil]::getArrayInstance_0()
        return $null
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.animationInterface.paintXY_3($graphics, [JR]::i32($x + $this.captionDx), [JR]::i32($y + $this.captionDy))
        $this.movieIndexedAnimationInterface.paintXY_3($graphics, [JR]::i32([JR]::i32($x + $this.captionDx) + $this.dx), [JR]::i32([JR]::i32($y + $this.captionDy) + $this.dy))
    }
    [void] paintThreedXYZ_4($graphics, $x, $y, $z) {
        $this.animationInterface.paintThreedXYZ_4($graphics, [JR]::i32($x + $this.captionDx), [JR]::i32($y + $this.captionDy), $z)
        $this.movieIndexedAnimationInterface.paintThreedXYZ_4($graphics, [JR]::i32([JR]::i32($x + $this.captionDx) + $this.dx), [JR]::i32([JR]::i32($y + $this.captionDy) + $this.dy), $z)
    }
}


