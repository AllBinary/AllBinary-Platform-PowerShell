# Generated Code Do Not Modify
# package org.allbinary.math

class FrameUtil : JObject {
    static [object] $instance = $null

    static FrameUtil() {
        [FrameUtil]::instance = [FrameUtil]::new().jinit_FrameUtil_0()
    }

    [void] initFields_FrameUtil() {
    }
    static [object] getInstance_0() {
        return [FrameUtil]::instance
        return $null
    }
    [object] jinit_FrameUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_FrameUtil()
        return $this
    }
    [object] getFrameForAngle_2($angle, $angleIncrement) {
        return [JR]::idiv($this.adjustAngleToFrameAngle_1($angle), $angleIncrement)
        return $null
    }
    [object] getFrameAngle_2($frame, $angleIncrement) {
        $frameAngle = [JR]::i32([JR]::imul($angleIncrement, $frame) - 90)
        return $this.adjustAngleToFrameAngle_1($frameAngle)
        return $null
    }
    [object] adjustAngleToFrameAngle_1($currentAngle) {
        $angleFactory = [AngleFactory]::getInstance_0()
        if (($currentAngle -gt 359)) {
            $currentAngle = ([JR]::i32($currentAngle - $angleFactory.TOTAL_ANGLE))
            while (($currentAngle -gt 359)) {
                $currentAngle = ([JR]::i32($currentAngle - $angleFactory.TOTAL_ANGLE))
            }
        }
        if (($currentAngle -lt 0)) {
            $currentAngle = ([JR]::i32($currentAngle + $angleFactory.TOTAL_ANGLE))
            while (($currentAngle -lt 0)) {
                $currentAngle = ([JR]::i32($currentAngle + $angleFactory.TOTAL_ANGLE))
            }
        }
        return $currentAngle
        return $null
    }
}


