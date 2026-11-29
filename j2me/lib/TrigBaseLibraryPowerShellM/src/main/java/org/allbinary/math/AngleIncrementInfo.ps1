# Generated Code Do Not Modify
# package org.allbinary.math

class AngleIncrementInfo : JObject {
    [object] $angleIncrement = 0
    [object] $DOWN_FRAME = $null
    [object] $UP_FRAME = $null
    [object] $LEFT_FRAME = $null
    [object] $RIGHT_FRAME = $null
    [object] $frameUtil = $null
    static [object] $INCREMENT = 'Inc: '

    [void] initFields_AngleIncrementInfo() {
        $this.frameUtil = [FrameUtil]::getInstance_0()
    }
    [object] jinit_AngleIncrementInfo_1($angleIncrement_l) {
        $this.jinit_JObject_0()
        $this.initFields_AngleIncrementInfo()
        $this.angleIncrement = $angleIncrement_l
        $angleFactory = [AngleFactory]::getInstance_0()
        $smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
        $this.DOWN_FRAME = $smallIntegerSingletonFactory.getAt_1([JR]::idiv($angleFactory.DOWN.getValue_0(), $this.angleIncrement))
        $this.UP_FRAME = $smallIntegerSingletonFactory.getAt_1($angleFactory.UP.getValue_0())
        $this.LEFT_FRAME = $smallIntegerSingletonFactory.getAt_1([JR]::idiv($angleFactory.LEFT.getValue_0(), $this.angleIncrement))
        $this.RIGHT_FRAME = $smallIntegerSingletonFactory.getAt_1([JR]::idiv($angleFactory.RIGHT.getValue_0(), $this.angleIncrement))
        return $this
    }
    [object] getFrameAngle_1($frame) {
        return $this.frameUtil.getFrameAngle_2($frame, $this.angleIncrement)
        return $null
    }
    [object] getAngleIncrement_0() {
        return $this.angleIncrement
        return $null
    }
    [object] toString_0() {
        return [StringMaker]::new().jinit_StringMaker_0().append_1([AngleIncrementInfo]::INCREMENT).appendshort_1($this.angleIncrement).toString_0()
        return $null
    }
    [object] getClosestGeneralDirection_1($angle) {
        $closestDirection = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(360)
        if (([JR]::i32($this.UP_FRAME.intValue_0() - $angle) -lt [JR]::i32($closestDirection.intValue_0() - $angle))) {
            $closestDirection = $this.UP_FRAME
        }
        if (([JR]::i32($this.DOWN_FRAME.intValue_0() - $angle) -lt [JR]::i32($closestDirection.intValue_0() - $angle))) {
            $closestDirection = $this.DOWN_FRAME
        }
        if (([JR]::i32($this.LEFT_FRAME.intValue_0() - $angle) -lt [JR]::i32($closestDirection.intValue_0() - $angle))) {
            $closestDirection = $this.LEFT_FRAME
        }
        if (([JR]::i32($this.RIGHT_FRAME.intValue_0() - $angle) -lt [JR]::i32($closestDirection.intValue_0() - $angle))) {
            $closestDirection = $this.RIGHT_FRAME
        }
        return $closestDirection.intValue_0()
        return $null
    }
}


