# Generated Code Do Not Modify
# package org.allbinary.math

class AngleInfo : JObject {
    [object] $angleIncrementInfo = $null
    [object] $angle_0 = 0
    [object] $frameUtil = $null
    static [object] $ANGLE_5 = 'Angle: '

    [void] initFields_AngleInfo() {
        $this.angle_0 = 0
        $this.frameUtil = [FrameUtil]::getInstance_0()
    }
    static [object] getInstance_1($angleIncrement) {
        return [AngleInfo]::new().jinit_AngleInfo_1([AngleIncrementInfoFactory]::getInstance_0().getAt_1($angleIncrement))
        return $null
    }
    [object] jinit_AngleInfo_1($angleIncrementInfo_l) {
        $this.jinit_JObject_0()
        $this.initFields_AngleInfo()
        $this.angleIncrementInfo = $angleIncrementInfo_l
        return $this
    }
    [void] adjustAngle_1($frame) {
        $newAngle = [JR]::i32([JR]::imul($this.angleIncrementInfo.getAngleIncrement_0(), $frame) - 90)
        $this.setAngle_1([JR]::i16($this.frameUtil.adjustAngleToFrameAngle_1($newAngle)))
    }
    [object] getAngle_0() {
        return $this.angle_0
        return $null
    }
    [void] setAngle_1($angle_l) {
        $this.angle_0 = $angle_l
    }
    [object] getAngleIncrementInfo_0() {
        return $this.angleIncrementInfo
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([AngleInfo]::ANGLE_5)
        $stringBuffer.appendshort_1($this.angle_0)
        $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($this.getAngleIncrementInfo_0()))
        return $stringBuffer.toString_0()
        return $null
    }
}


