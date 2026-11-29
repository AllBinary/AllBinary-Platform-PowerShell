# Generated Code Do Not Modify
# package org.allbinary.math

class RectangleCollisionPointUtil : JObject {

    [void] initFields_RectangleCollisionPointUtil() {
    }
    [object] jinit_RectangleCollisionPointUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_RectangleCollisionPointUtil()
        return $this
    }
    static [object] allPointsInside_5($rectX1, $rectY1, $rectX2, $rectY2, $list) {
        $rectangleCollisionUtil = [RectangleCollisionUtil]::getInstance_0()
        $point = $null
        $index = $list.size_0()
        for (; ((--$index) -ge 0); ) {
            $point = $list.objectArray[$index]
            if ((-not $rectangleCollisionUtil.isInside_6($rectX1, $rectY1, $rectX2, $rectY2, $point.getX_0(), $point.getY_0()))) {
                return $false
            }
        }
        return $true
        return $null
    }
    static [object] allPointsInsideCell_7($rectX1, $rectY1, $rectX2, $rectY2, $list, $xCellSize, $yCellSize) {
        $rectangleCollisionUtil = [RectangleCollisionUtil]::getInstance_0()
        $point = $null
        $index = $list.size_0()
        for (; ((--$index) -ge 0); ) {
            $point = $list.objectArray[$index]
            if ((-not $rectangleCollisionUtil.isInside_6($rectX1, $rectY1, $rectX2, $rectY2, [JR]::imul($point.getX_0(), $xCellSize), [JR]::imul($point.getY_0(), $yCellSize)))) {
                return $false
            }
        }
        return $true
        return $null
    }
}


