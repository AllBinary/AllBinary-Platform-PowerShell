# Generated Code Do Not Modify
# package org.allbinary.animation.special

class TitleAnimation : SpecialAnimation {
    [object] $systemWrapper = $null
    [object] $deltaX = 0.0
    [object] $deltaY = 0.0
    [object] $deltaZ = 0.0
    [object] $basicColorArray = $null
    [object] $dxArray = $null
    [object] $dyArray = $null
    [object] $widthP = 0
    [object] $animationInterfaceArray = $null
    [object] $sizeP = 0
    [object] $y = 0
    [object] $lastFrameStartTime = 0L
    [object] $displayInfoSingleton = $null
    [object] $CLEAR_COLOR = $null

    [void] initFields_TitleAnimation() {
        $this.systemWrapper = [ABSystemWrapper]::getInstance_0()
        $this.displayInfoSingleton = [DisplayInfoSingleton]::getInstance_0()
        $this.CLEAR_COLOR = [BasicColorFactory]::getInstance_0().CLEAR_COLOR
    }
    static [object] createAnimation_6($animationInterfaceArray_l, $basicColorArray_l, $dxArray_l, $dyArray_l, $y_l, $width) {
        return [TitleAnimation]::new().jinit_TitleAnimation_7($animationInterfaceArray_l, $basicColorArray_l, $dxArray_l, $dyArray_l, $y_l, $width, [IndexedAnimationBehavior]::new().jinit_IndexedAnimationBehavior_2(1, 250))
        return $null
    }
    [object] jinit_TitleAnimation_7($animationInterfaceArray_l, $basicColorArray_l, $dxArray_l, $dyArray_l, $y_l, $width, $animationBehavior) {
        $this.jinit_SpecialAnimation_1($animationBehavior)
        $this.initFields_TitleAnimation()
        $this.lastFrameStartTime = $this.systemWrapper.currentTimeMillis_0()
        $this.animationInterfaceArray = $animationInterfaceArray_l
        $this.sizeP = $this.animationInterfaceArray.Length
        $this.basicColorArray = $basicColorArray_l
        $this.dxArray = $dxArray_l
        $this.dyArray = $dyArray_l
        $this.y = $y_l
        $this.widthP = $width
        $this.reset_0()
        return $this
    }
    [void] nextFrame_0() {
        $currentTime = $this.systemWrapper.currentTimeMillis_0()
        $totalTimeElapsed = [JR]::i64($currentTime - $this.lastFrameStartTime)
        $indexedAnimationBehavior = $this.getAnimationBehavior_0()
        if (($totalTimeElapsed -gt $indexedAnimationBehavior.frameDelayTime)) {
            $this.previousFrame_0()
            $this.lastFrameStartTime = $currentTime
        }
        if (([JR]::eq($this.animationInterfaceArray[0].getFrame_0(), 0))) {
            $indexedAnimationBehavior.loopIndex++
        }
    }
    [object] isComplete_0() {
        $indexedAnimationBehavior = $this.getAnimationBehavior_0()
        if (((($indexedAnimationBehavior.loopTotal -eq [JR]::i32(-1)) -or ($indexedAnimationBehavior.loopIndex -lt $indexedAnimationBehavior.loopTotal)) -or ($this.getFrame_0() -ne 0))) {
            return $false
        } else {
            return $true
        }
        return $null
    }
    [void] setSequence_1($sequence) {
    }
    [object] getSequence_0() {
        return [PrimitiveIntUtil]::getArrayInstance_0()
        return $null
    }
    [object] getSize_0() {
        return $this.animationInterfaceArray[0].getSize_0()
        return $null
    }
    [object] getFrame_0() {
        return $this.animationInterfaceArray[0].getFrame_0()
        return $null
    }
    [void] setFrame_1($frame) {
        $index = 0
        for (; ($index -lt $this.sizeP); $index++) {
            $this.animationInterfaceArray[$index].setFrame_1($frame)
        }
    }
    [void] setLastFrame_0() {
        $this.setFrame_1([JR]::i32($this.getSize_0() - 1))
    }
    [void] reset_0() {
        $this.setLastFrame_0()
        $indexedAnimationBehavior = ($this.getAnimationBehavior_0())
        $indexedAnimationBehavior.reset_0()
    }
    [void] previousFrame_0() {
        $index = 0
        for (; ($index -lt $this.sizeP); $index++) {
            $this.animationInterfaceArray[$index].previousFrame_0()
        }
    }
    [void] paintFrameXY_4($graphics, $frame, $x, $y_l) {
        $this.setFrame_1($frame)
        $this.paintXY_3($graphics, $x, $y_l)
    }
    [void] paintXY_3($graphics, $ax, $ay) {
        $x = 0
        if (($this.widthP -ne [JInteger]::MIN_VALUE)) {
            $x = ([JR]::idiv(([JR]::i32($this.displayInfoSingleton.getLastWidth_0() - $this.widthP)), 2))
        }
        $deltaX_l = 0
        $deltaY_l = 0
        $index = 0
        for (; ($index -lt $this.sizeP); $index++) {
            $deltaX_l = [JR]::i32($this.dxArray[$index] + $x)
            $deltaY_l = [JR]::i32($this.dyArray[$index] + $this.y)
            if ((-not [JR]::eq($this.basicColorArray[$index], $this.CLEAR_COLOR))) {
                $this.basicSetColorUtil.setBasicColorP_2($graphics, $this.basicColorArray[$index])
            }
            $this.animationInterfaceArray[$index].paintXY_3($graphics, $deltaX_l, $deltaY_l)
        }
    }
}


