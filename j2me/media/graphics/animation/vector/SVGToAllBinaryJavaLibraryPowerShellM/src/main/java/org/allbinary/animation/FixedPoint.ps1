# Generated Code Do Not Modify
# package org.allbinary.animation

class FixedPoint : JObject {
    [object] $ONE = 0
    static [object] $instance = $null

    static FixedPoint() {
        [FixedPoint]::instance = [FixedPoint]::new().jinit_FixedPoint_0()
    }

    [void] initFields_FixedPoint() {
        $this.ONE = ([int]1 -shl 16)
    }

    [object] jinit_FixedPoint_0() {
        $this.jinit_JObject_0()
        $this.initFields_FixedPoint()
        return $this
    }
    static [object] getInstance_0() {
        return [FixedPoint]::instance
        return $null
    }
    [object] toFixed_1([double]$val) {
        return [JR]::d2i((($val * 65536.0)))
        return $null
    }
    [object] toFixed_1([double]$val) {
        return [JR]::d2i(([JR]::f32($val * [JR]::f32(65536.0))))
        return $null
    }
    [object] mul_2($a, $b) {
        return [JR]::i32((([long]([JR]::lmul([long]($a), [long]($b))) -shr 16)))
        return $null
    }
    [object] div_2($a, $b) {
        return [JR]::i32(([JR]::ldiv((([long]([long]($a)) -shl 16)), [long]($b))))
        return $null
    }
    [object] toInt_1($fixed) {
        return ([int]$fixed -shr 16)
        return $null
    }
}


