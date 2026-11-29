# Generated Code Do Not Modify
# package org.allbinary.logic.math

class BasicDecimal : JObject {
    [object] $units = 0L
    [object] $scaled = 0
    [object] $factor = 0
    [object] $factorValue = 0
    static [object] $ZERO_BIGDECIMAL = $null

    static BasicDecimal() {
        [BasicDecimal]::ZERO_BIGDECIMAL = [BasicDecimal]::new().jinit_BasicDecimal_1(0)
    }

    [void] initFields_BasicDecimal() {
        $this.factor = [ScaleFactorFactory]::getInstance_0().DEFAULT_SCALE_FACTOR
        $this.factorValue = [ScaleFactorFactory]::getInstance_0().DEFAULT_SCALE_VALUE
    }
    static [object] createBigDecimal_1($bigDecimal) {
        return [BasicDecimal]::new().jinit_BasicDecimal_1($bigDecimal.getUnscaled_0())
        return $null
    }
    [object] jinit_BasicDecimal_1($units_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicDecimal()
        $this.units = $units_l
        $this.updateScaled_0()
        return $this
    }
    [void] setint_1($value) {
        $this.units = [long]($value)
        $this.updateScaled_0()
    }
    [void] setlong_1($value) {
        $this.units = $value
        $this.updateScaled_0()
    }
    [void] set_1($bigDecimal) {
        $this.units = $bigDecimal.getUnscaled_0()
        $this.updateScaled_0()
    }
    [void] addint_1($value) {
        $this.units = [JR]::i64($this.units + [long]($value))
        $this.updateScaled_0()
    }
    [void] addlong_1($value) {
        $this.units = [JR]::i64($this.units + $value)
        $this.updateScaled_0()
    }
    [void] add_1($bigDecimal) {
        $this.units = [JR]::i64($this.units + $bigDecimal.getUnscaled_0())
        $this.updateScaled_0()
    }
    [void] subtractint_1($value) {
        $this.units = [JR]::i64($this.units - [long]($value))
        $this.updateScaled_0()
    }
    [void] subtractlong_1($value) {
        $this.units = [JR]::i64($this.units - $value)
        $this.updateScaled_0()
    }
    [void] subtract_1($bigDecimal) {
        $this.units = [JR]::i64($this.units - $bigDecimal.getUnscaled_0())
        $this.updateScaled_0()
    }
    [void] multiplyint_1($value) {
        $this.units = [JR]::lmul($this.units, [long]($value))
        $this.updateScaled_0()
    }
    [void] multiplylong_1($value) {
        $this.units = [JR]::lmul($this.units, $value)
        $this.updateScaled_0()
    }
    [void] multiply_1($bigDecimal) {
        $this.units = [JR]::lmul($this.units, $bigDecimal.getUnscaled_0())
        $this.updateScaled_0()
    }
    [void] divideint_1($value) {
        $this.units = [JR]::ldiv($this.units, [long]($value))
        $this.updateScaled_0()
    }
    [void] dividelong_1($value) {
        $this.units = [JR]::ldiv($this.units, $value)
        $this.updateScaled_0()
    }
    [void] divide_1($bigDecimal) {
        $this.units = [JR]::ldiv($this.units, $bigDecimal.getUnscaled_0())
        $this.updateScaled_0()
    }
    [object] getUnscaled_0() {
        return $this.units
        return $null
    }
    [void] updateScaled_0() {
        $this.scaled = [JR]::i32(([JR]::ldiv($this.units, [long]($this.factorValue))))
    }
    [object] getScaled_0() {
        return $this.scaled
        return $null
    }
    [object] toString_0() {
        return [JLong]::toString_1($this.units)
        return $null
    }
    [object] getScaledFactor_0() {
        return $this.factor
        return $null
    }
    [object] getScaledFactorValue_0() {
        return $this.factorValue
        return $null
    }
}


