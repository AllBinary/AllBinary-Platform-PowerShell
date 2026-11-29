# Generated Code Do Not Modify
# package org.allbinary.math

class DistanceUtil : JObject {
    [object] $mathUtil = $null
    static [object] $instance = $null

    static DistanceUtil() {
        [DistanceUtil]::instance = [DistanceUtil]::new().jinit_DistanceUtil_0()
    }

    [void] initFields_DistanceUtil() {
        $this.mathUtil = [MathUtil]::getInstance_0()
    }

    [object] jinit_DistanceUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_DistanceUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [DistanceUtil]::instance
        return $null
    }
    [object] getDistance_4($x1, $y1, $x2, $y2) {
        $dx = [JR]::i32($x1 - $x2)
        $dy = [JR]::i32($y1 - $y2)
        return $this.mathUtil.sqrt_1([JR]::i32(([JR]::imul($dx, $dx)) + ([JR]::imul($dy, $dy))))
        return $null
    }
}


