# Generated Code Do Not Modify
# package org.allbinary.logic.math.vector

class XAxisMathVector : MathVector {

    [void] initFields_XAxisMathVector() {
    }
    [object] jinit_XAxisMathVector_2($magnitudeBasicDecimal_l, $direction_l) {
        $this.jinit_MathVector_2($magnitudeBasicDecimal_l, $direction_l)
        $this.initFields_XAxisMathVector()
        $this.calculate_0()
        return $this
    }
    [void] calculate_0() {
        $result = [YAxisMathVectorUtil]::calculate_2($this.getMagnitude_0().getUnscaled_0(), $this.getDirection_0())
        $this.resultBasicDecimal = [BasicDecimal]::new().jinit_BasicDecimal_1($result)
    }
}


