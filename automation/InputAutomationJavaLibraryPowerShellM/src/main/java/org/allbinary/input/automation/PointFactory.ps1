# Generated Code Do Not Modify
# package org.allbinary.input.automation

class PointFactory : JObject {
    static [object] $pointArray = $null

    static PointFactory() {
        [PointFactory]::pointArray = [JR]::newArray2('object', 3000, 3000)
    }

    [void] initFields_PointFactory() {
    }
    [object] jinit_PointFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PointFactory()
        return $this
    }
    static [object] getInstance_2($x, $y) {
        $point = [PointFactory]::pointArray[$x][$y]
        if (([JR]::isNull($point))) {
            [PointFactory]::pointArray[$x][$y] = [Point]::new().jinit_Point_2($x, $y)
            $point = [PointFactory]::pointArray[$x][$y]
        }
        return $point
        return $null
    }
}


