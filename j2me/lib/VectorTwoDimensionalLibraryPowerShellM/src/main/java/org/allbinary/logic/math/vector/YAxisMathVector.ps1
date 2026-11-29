# Generated Code Do Not Modify
# package org.allbinary.logic.math.vector

class YAxisMathVector : MathVector {

    [void] initFields_YAxisMathVector() {
    }
    [object] jinit_YAxisMathVector_2($magnitudeBasicDecimal_l, $direction_l) {
        $this.jinit_MathVector_2($magnitudeBasicDecimal_l, $direction_l)
        $this.initFields_YAxisMathVector()
        $this.calculate_0()
        return $this
    }
    [object] getResult_0() {
        return $this.resultBasicDecimal
        return $null
    }
    [void] calculate_0() {
        $result = [YAxisMathVectorUtil]::calculate_2($this.getMagnitude_0().getUnscaled_0(), $this.getDirection_0())
        $this.resultBasicDecimal = [BasicDecimal]::new().jinit_BasicDecimal_1($result)
    }
}


