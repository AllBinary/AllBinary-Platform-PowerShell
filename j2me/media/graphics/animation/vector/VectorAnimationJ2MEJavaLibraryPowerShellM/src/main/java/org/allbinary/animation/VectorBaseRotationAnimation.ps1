# Generated Code Do Not Modify
# package org.allbinary.animation

class VectorBaseRotationAnimation : RotationAnimation {
    static [string] $jinterfaces = ' VectorAnimationInterface '
    [object] $currentPoints = $null

    [void] initFields_VectorBaseRotationAnimation() {
        $this.currentPoints = [NullUtil]::getInstance_0().NULL_INT_ARRAY_ARRAY_ARRAY
    }
    [object] jinit_VectorBaseRotationAnimation_4($angleInfo_l, $currentPoints_l, $basicColor_l, $animationBehavior) {
        $this.jinit_RotationAnimation_3($angleInfo_l, [CircularIndexUtil]::createInstance_1([JR]::idiv(360, $angleInfo_l.getAngleIncrementInfo_0().getAngleIncrement_0())), $animationBehavior)
        $this.initFields_VectorBaseRotationAnimation()
        $this.setPoints_1($currentPoints_l)
        $this.setBasicColorP_1($basicColor_l)
        return $this
    }
    [object] getAnimationSize_0() {
        return $this.getSize_0()
        return $null
    }
    [object] getFrame_0() {
        return $this.circularIndexUtil.getIndex_0()
        return $null
    }
    [void] setFrame_1($index) {
        $this.circularIndexUtil.setIndex_1($index)
    }
    [void] nextFrame_0() {
        $this.circularIndexUtil.next_0()
    }
    [void] previousFrame_0() {
        $this.circularIndexUtil.previous_0()
    }
    [object] getSize_0() {
        return $this.currentPoints.Length
        return $null
    }
    [void] setSequence_1($sequence) {
    }
    [object] getSequence_0() {
        return [PrimitiveIntUtil]::getArrayInstance_0()
        return $null
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.basicSetColorUtil.setBasicColorP_2($graphics, $this.basicColor)
        try {
            $nextPointX = 0
            $nextPointY = 0
            $nextPoint = $null
            $point = $null
            $currentPointsFrame = $this.currentPoints[$this.circularIndexUtil.getIndex_0()]
            $size = $currentPointsFrame.Length
            $index = [JR]::i32($size - 2)
            while (((--$index) -ge 0)) {
                $nextPoint = $currentPointsFrame[$index]
                $point = $currentPointsFrame[[JR]::i32($index + 1)]
                $nextPointX = $nextPoint[0]
                $nextPointY = $nextPoint[1]
                if (($nextPointX -ne 1000)) {
                    $graphics.drawLine_4([JR]::i32($point[0] + $x), [JR]::i32($point[1] + $y), [JR]::i32($nextPointX + $x), [JR]::i32($nextPointY + $y))
                } else {
                    $index--
                }
            }
        } catch {
            $jcaughtN68756 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68756, [Exception])) {
                $e = $jcaughtN68756
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'paintVectors', $e)
            } else {
                throw $jcaughtN68756
            }
        }
    }
    [object] getPoints_1($frame) {
        return $this.currentPoints[$frame]
        return $null
    }
    [void] setPoints_1($currentPoints_l) {
        $this.currentPoints = $currentPoints_l
        $this.circularIndexUtil = [CircularIndexUtil]::createInstance_1($this.currentPoints.Length)
    }
    [object] getBasicColorP_0() {
        return ([RotationAnimation]$this).getBasicColorP_0()
        return $null
    }
    [void] setBasicColorP_1($basicColor_l) {
        ([RotationAnimation]$this).setBasicColorP_1($basicColor_l)
    }
}


