# Generated Code Do Not Modify
# package org.allbinary.vector

class PointsUtil : JObject {
    static [object] $instance = $null

    static PointsUtil() {
        [PointsUtil]::instance = [PointsUtil]::new().jinit_PointsUtil_0()
    }

    [void] initFields_PointsUtil() {
    }

    [object] jinit_PointsUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_PointsUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [PointsUtil]::instance
        return $null
    }
    [object] adjustXY_3($points, $x, $y) {
        $size = $points.Length
        $newPoints = [JR]::newArray3('int', $size, 0, 0)
        $index = 0
        for (; ($index -lt $size); $index++) {
            $size2 = $points[$index].Length
            $newPoints[$index] = [JR]::newArray2('int', $size2, 2)
            $index2 = 0
            for (; ($index2 -lt $size2); $index2++) {
                if ((-not [JR]::eq($points[$index][$index2][0], 1000))) {
                    $newPoints[$index][$index2][0] = ($points[$index][$index2][0] + $x)
                    $newPoints[$index][$index2][1] = ($points[$index][$index2][1] + $y)
                } else {
                    $newPoints[$index][$index2][0] = 1000
                    $newPoints[$index][$index2][1] = 1000
                }
            }
        }
        return $newPoints
        return $null
    }
    [object] adjust_2($points, $both) {
        return $this.adjust_3($points, $both, $both)
        return $null
    }
    [object] adjust_3($points, $x, $y) {
        $newPoints = [JR]::newArray2('int', $points.Length, 2)
        $index2 = 0
        for (; ($index2 -lt $points.Length); $index2++) {
            if ((-not [JR]::eq($points[$index2][0], 1000))) {
                $newPoints[$index2][0] = ($points[$index2][0] + $x)
                $newPoints[$index2][1] = ($points[$index2][1] + $y)
            } else {
                $newPoints[$index2][0] = 1000
                $newPoints[$index2][1] = 1000
            }
        }
        return $newPoints
        return $null
    }
}


