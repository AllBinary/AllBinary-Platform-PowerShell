# Generated Code Do Not Modify
# package org.allbinary.math

class AngleFactory : JObject {
    [object] $logUtil = $null
    [object] $TOTAL_ANGLE = 0
    [object] $QUARTER_TOTAL_ANGLE = 0
    [object] $angleArray = $null
    [object] $NEGATIVE_ONE = 0
    [object] $NOT_ANGLE = $null
    [object] $DOWN = $null
    [object] $UP = $null
    [object] $LEFT = $null
    [object] $RIGHT = $null
    [object] $frameUtil = $null
    static [object] $instance = $null

    static AngleFactory() {
        [AngleFactory]::instance = [AngleFactory]::new().jinit_AngleFactory_0()
    }

    [void] initFields_AngleFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.TOTAL_ANGLE = 360
        $this.QUARTER_TOTAL_ANGLE = 90
        $this.angleArray = [object[]]::new($this.TOTAL_ANGLE)
        $this.NEGATIVE_ONE = [JR]::i16([JR]::i32(-1))
        $this.NOT_ANGLE = [NamedAngle]::new().jinit_NamedAngle_2($this.NEGATIVE_ONE, [CommonStrings]::getInstance_0().EMPTY)
        $this.frameUtil = [FrameUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [AngleFactory]::instance
        return $null
    }
    [object] jinit_AngleFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AngleFactory()
        $commonPhoneStrings = [CommonPhoneStrings]::getInstance_0()
        $total = [JR]::i16($this.angleArray.Length)
        $this.UP = [NamedAngle]::new().jinit_NamedAngle_2([JR]::i16(0), $commonPhoneStrings.UP)
        $this.angleArray[0] = $this.UP
        $index = 1
        for (; ($index -lt 90); $index++) {
            $this.angleArray[$index] = [Angle]::new().jinit_Angle_1([JR]::i16($index))
        }
        $this.RIGHT = [NamedAngle]::new().jinit_NamedAngle_2([JR]::i16(90), $commonPhoneStrings.RIGHT)
        $this.angleArray[90] = $this.RIGHT
        $index = 91
        for (; ($index -lt 180); $index++) {
            $this.angleArray[$index] = [Angle]::new().jinit_Angle_1([JR]::i16($index))
        }
        $this.DOWN = [NamedAngle]::new().jinit_NamedAngle_2([JR]::i16(180), $commonPhoneStrings.DOWN)
        $this.angleArray[180] = $this.DOWN
        $index = 181
        for (; ($index -lt 270); $index++) {
            $this.angleArray[$index] = [Angle]::new().jinit_Angle_1([JR]::i16($index))
        }
        $this.LEFT = [NamedAngle]::new().jinit_NamedAngle_2([JR]::i16(270), $commonPhoneStrings.LEFT)
        $this.angleArray[270] = $this.LEFT
        $index = 271
        for (; ($index -lt $total); $index++) {
            $this.angleArray[$index] = [Angle]::new().jinit_Angle_1([JR]::i16($index))
        }
        return $this
    }
    [object] getAt_1($index) {
        $adjustedIndex = $this.frameUtil.adjustAngleToFrameAngle_1($index)
        return $this.angleArray[$adjustedIndex]
        return $null
    }
    [object] getClosestDirection_1($angle) {
        if ((((($angle -ge 315) -and ($angle -lt 360))) -or ((($angle -ge 0) -and ($angle -lt 45))))) {
            return $this.UP
        } elseif ((($angle -ge 45) -and ($angle -lt 135))) {
            return $this.RIGHT
        } elseif ((($angle -ge 135) -and ($angle -lt 225))) {
            return $this.DOWN
        } elseif ((($angle -ge 225) -and ($angle -lt 315))) {
            return $this.LEFT
        }
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getGeneralDirection_0() {
        return $this.NOT_ANGLE
        return $null
    }
    static [void] main_1($args_) {
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        $angleFactory = [AngleFactory]::getInstance_0()
        $index = 0
        for (; ($index -lt 360); $index++) {
            $stringMaker.appendint_1($index).append_1([CommonSeps]::getInstance_0().FORWARD_SLASH).appendshort_1($angleFactory.getClosestDirection_1($index).getValue_0()).append_1([CommonSeps]::getInstance_0().NEW_LINE)
        }
        [LogUtil]::getInstance_0().putF_3($stringMaker.toString_0(), 'main', 'main')
    }
}


