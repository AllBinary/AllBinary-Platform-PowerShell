# Generated Code Do Not Modify
# package org.allbinary.animation

class PGUtil : JObject {
    static [object] $instance = $null

    static PGUtil() {
        [PGUtil]::instance = [PGUtil]::new().jinit_PGUtil_0()
    }

    [void] initFields_PGUtil() {
    }

    [object] jinit_PGUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_PGUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [PGUtil]::instance
        return $null
    }
    [void] flattenCubicBezier_12($x0, $y0, $x1, $y1, $x2, $y2, $x3, $y3, $outX, $outY, $count, $maxPoints) {
        $fixedPoint = [FixedPoint]::getInstance_0()
        $steps = 10
        $i = 1
        for (; ($i -le $steps); $i++) {
            $t = $fixedPoint.div_2($fixedPoint.toFixed_1([double]($i)), $fixedPoint.toFixed_1($steps))
            $mt = [JR]::i32($fixedPoint.ONE - $t)
            $mt3 = $fixedPoint.mul_2($fixedPoint.mul_2($mt, $mt), $mt)
            $mt2t3 = [JR]::imul(3, $fixedPoint.mul_2($fixedPoint.mul_2($mt, $mt), $t))
            $mtt23 = [JR]::imul(3, $fixedPoint.mul_2($fixedPoint.mul_2($mt, $t), $t))
            $t3 = $fixedPoint.mul_2($fixedPoint.mul_2($t, $t), $t)
            $x = [JR]::i32([JR]::i32([JR]::i32($fixedPoint.mul_2($mt3, $x0) + $fixedPoint.mul_2($mt2t3, $x1)) + $fixedPoint.mul_2($mtt23, $x2)) + $fixedPoint.mul_2($t3, $x3))
            $y = [JR]::i32([JR]::i32([JR]::i32($fixedPoint.mul_2($mt3, $y0) + $fixedPoint.mul_2($mt2t3, $y1)) + $fixedPoint.mul_2($mtt23, $y2)) + $fixedPoint.mul_2($t3, $y3))
            if (($count[0] -lt $maxPoints)) {
                $outX[$count[0]] = $x
                $outY[$count[0]] = $y
                $count[0]++
            }
        }
    }
}


