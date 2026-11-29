# Generated Code Do Not Modify
# package org.allbinary.math

class AngleIncrementInfoFactory : JObject {
    [object] $angleIncrementInfo = $null
    static [object] $instance = $null

    static AngleIncrementInfoFactory() {
        [AngleIncrementInfoFactory]::instance = [AngleIncrementInfoFactory]::new().jinit_AngleIncrementInfoFactory_0()
    }

    [void] initFields_AngleIncrementInfoFactory() {
        $this.angleIncrementInfo = [object[]]::new([AngleFactory]::getInstance_0().TOTAL_ANGLE)
    }

    [object] jinit_AngleIncrementInfoFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AngleIncrementInfoFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [AngleIncrementInfoFactory]::instance
        return $null
    }
    [object] getAt_1($angleIncrement) {
        $halfAngleIncrement = (([int]$angleIncrement -shr 1))
        $angleIncrementInfo_l = $null
        $angleIncrementInfoCanBeNull = $this.angleIncrementInfo[$halfAngleIncrement]
        if (([JR]::isNull($angleIncrementInfoCanBeNull))) {
            $angleIncrementInfo_l = [AngleIncrementInfo]::new().jinit_AngleIncrementInfo_1($angleIncrement)
            $this.angleIncrementInfo[$halfAngleIncrement] = $angleIncrementInfo_l
            return $angleIncrementInfo_l
        } else {
            $angleIncrementInfo_l = $angleIncrementInfoCanBeNull
        }
        return $angleIncrementInfo_l
        return $null
    }
}


