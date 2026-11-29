# Generated Code Do Not Modify
# package org.allbinary.logic.math.vector

class MathVector : JObject {
    static [string] $jinterfaces = ' MathVectorInterface '
    [object] $magnitudeBasicDecimal = $null
    [object] $direction = 0
    [object] $resultBasicDecimal = $null

    [void] initFields_MathVector() {
    }
    [object] jinit_MathVector_2($magnitudeBasicDecimal_l, $direction_l) {
        $this.jinit_JObject_0()
        $this.initFields_MathVector()
        $this.magnitudeBasicDecimal = $magnitudeBasicDecimal_l
        $this.direction = $direction_l
        return $this
    }
    [object] getMagnitude_0() {
        return $this.magnitudeBasicDecimal
        return $null
    }
    [object] getDirection_0() {
        return $this.direction
        return $null
    }
    [object] getResult_0() {
        return $this.resultBasicDecimal
        return $null
    }
}


