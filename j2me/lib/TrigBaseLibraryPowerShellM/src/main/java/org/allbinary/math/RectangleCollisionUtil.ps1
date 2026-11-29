# Generated Code Do Not Modify
# package org.allbinary.math

class RectangleCollisionUtil : JObject {
    static [object] $instance = $null

    static RectangleCollisionUtil() {
        [RectangleCollisionUtil]::instance = [RectangleCollisionUtil]::new().jinit_RectangleCollisionUtil_0()
    }

    [void] initFields_RectangleCollisionUtil() {
    }
    static [object] getInstance_0() {
        return [RectangleCollisionUtil]::instance
        return $null
    }
    [object] jinit_RectangleCollisionUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_RectangleCollisionUtil()
        return $this
    }
    [object] isCollision_8($rectX1, $rectY1, $rectX2, $rectY2, $rect2X1, $rect2Y1, $rect2X2, $rect2Y2) {
        if ((((($rect2X1 -ge $rectX2) -or ($rect2Y1 -ge $rectY2)) -or ($rect2X2 -le $rectX1)) -or ($rect2Y2 -le $rectY1))) {
            return $false
        } else {
            return $true
        }
        return $null
    }
    [object] isInside_6($rectX1, $rectY1, $rectX2, $rectY2, $x, $y) {
        if ((((($x -ge $rectX2) -or ($y -ge $rectY2)) -or ($x -le $rectX1)) -or ($y -le $rectY1))) {
            return $false
        } else {
            return $true
        }
        return $null
    }
}


