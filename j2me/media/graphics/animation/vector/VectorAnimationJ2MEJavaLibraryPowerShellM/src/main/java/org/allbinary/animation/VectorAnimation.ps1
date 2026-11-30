# Generated Code Do Not Modify
# package org.allbinary.animation

class VectorAnimation : IndexedAnimation {
    static [string] $jinterfaces = ' VectorAnimationInterface '
    [object] $currentPoints = $null
    [object] $circularIndexUtil = $null

    [void] initFields_VectorAnimation() {
        $this.currentPoints = [NullUtil]::getInstance_0().NULL_INT_ARRAY_ARRAY_ARRAY
        $this.circularIndexUtil = [CircularIndexUtil]::createInstance_1(0)
    }
    static [object] createVectorAnimation_3($currentPoints2, $basicColor_l, $animationBehavior) {
        $currentPoints_l = [JR]::newArray3('int', 1, $currentPoints2.Length, 2)
        $size = $currentPoints2.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $currentPoints_l[0][$index][0] = $currentPoints2[$index][0]
            $currentPoints_l[0][$index][1] = $currentPoints2[$index][1]
        }
        return [VectorAnimation]::new().jinit_VectorAnimation_3($currentPoints_l, $basicColor_l, $animationBehavior)
        return $null
    }
    [object] jinit_VectorAnimation_3($currentPoints_l, $basicColor_l, $animationBehavior) {
        $this.jinit_IndexedAnimation_1($animationBehavior)
        $this.initFields_VectorAnimation()
        $this.setPoints_1($currentPoints_l)
        $this.setBasicColorP_1($basicColor_l)
        return $this
    }
    [void] setBasicColorP_1($basicColor_l) {
        $changed = $false
        if ((([JR]::isNull($this.getBasicColorP_0())) -or ($this.getBasicColorP_0().intValue_0() -ne $basicColor_l.intValue_0()))) {
            $changed = $true
        }
        ([IndexedAnimation]$this).setBasicColorP_1($basicColor_l)
        if ($changed) {
            $this.updateModifiers_0()
        }
    }
    [void] changeBasicColor_1($basicColor_l) {
        $changed = $false
        if ((([JR]::isNull($this.getChangeBasicColor_0())) -or ($this.getChangeBasicColor_0().intValue_0() -ne $basicColor_l.intValue_0()))) {
            $changed = $true
        }
        ([IndexedAnimation]$this).changeBasicColor_1($basicColor_l)
        if ($changed) {
            $this.updateModifiers_0()
        }
    }
    [void] setAlpha_1($alpha) {
        $changed = $false
        if ((-not [JR]::eq($this.alphaP, $alpha))) {
            $changed = $true
        }
        ([IndexedAnimation]$this).setAlpha_1($alpha)
        if ($changed) {
            $this.updateModifiers_0()
        }
    }
    [void] setScale_2($scaleX, $scaleY) {
    }
    [void] setMaxScale_2($maxScaleX, $maxScaleY) {
    }
    [void] updateModifiers_0() {
    }
    [object] getAnimationSize_0() {
        return $this.getSize_0()
        return $null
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
    [void] nextFrame_0() {
        $this.circularIndexUtil.next_0()
    }
    [void] previousFrame_0() {
        $this.circularIndexUtil.previous_0()
    }
    [void] paintVectors_3($graphics, $x, $y) {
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
            $jcaughtN69699 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69699, [Exception])) {
                $e = $jcaughtN69699
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'paintVectors', $e)
            } else {
                throw $jcaughtN69699
            }
        }
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.basicSetColorUtil.setBasicColorP_2($graphics, $this.basicColor)
        $this.paintVectors_3($graphics, $x, $y)
    }
    [object] getFrame_0() {
        return $this.circularIndexUtil.getIndex_0()
        return $null
    }
    [void] setFrame_1($index) {
        $this.circularIndexUtil.setIndex_1($index)
    }
    [object] getPoints_1($frame) {
        return $this.currentPoints[$frame]
        return $null
    }
    [void] setPoints_1($currentPoints_l) {
        $this.currentPoints = $currentPoints_l
        $this.circularIndexUtil = [CircularIndexUtil]::createInstance_1($currentPoints_l.Length)
    }
    [object] getBasicColorP_0() {
        return ([IndexedAnimation]$this).getBasicColorP_0()
        return $null
    }
}


