# Generated Code Do Not Modify
# package org.allbinary.logic.math.vector

class AxisMathVectorUtil : JObject {
    [object] $noDecimalTrigTable = $null
    static [object] $instance = $null

    static AxisMathVectorUtil() {
        [AxisMathVectorUtil]::instance = [AxisMathVectorUtil]::new().jinit_AxisMathVectorUtil_0()
    }

    [void] initFields_AxisMathVectorUtil() {
        $this.noDecimalTrigTable = [NoDecimalTrigTable]::getInstance_0()
    }

    [object] jinit_AxisMathVectorUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_AxisMathVectorUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [AxisMathVectorUtil]::instance
        return $null
    }
    [object] calculateX_2($magnitude, $angle) {
        return [JR]::ldiv([JR]::lmul($magnitude, $this.noDecimalTrigTable.cos_1($angle)), 10L)
        return $null
    }
    [object] calculateY_2($magnitude, $angle) {
        return [JR]::ldiv([JR]::lmul($magnitude, $this.noDecimalTrigTable.sin_1($angle)), 10L)
        return $null
    }
    [object] calculateZ_2($magnitude, $otherAngle) {
        return [JR]::ldiv([JR]::lmul($magnitude, $this.noDecimalTrigTable.sin_1($otherAngle)), 10L)
        return $null
    }
}


