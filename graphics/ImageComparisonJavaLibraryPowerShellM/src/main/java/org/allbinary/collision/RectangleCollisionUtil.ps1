# Generated Code Do Not Modify
# package org.allbinary.collision

class RectangleCollisionUtil : JObject {

    [void] initFields_RectangleCollisionUtil() {
    }
    [object] jinit_RectangleCollisionUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_RectangleCollisionUtil()
        return $this
    }
    static [object] isCollision_2([object]$rectangle, [object]$point) {
        if ((((($point.getX_0() -gt ([JR]::i32($rectangle.x + $rectangle.getWidth_0()))) -or ($point.getY_0() -gt ([JR]::i32($rectangle.y + $rectangle.getHeight_0())))) -or ($point.getX_0() -lt $rectangle.x)) -or ($point.getY_0() -lt $rectangle.y))) {
            return $false
        } else {
            return $true
        }
        return $null
    }
    static [object] isCollision_2([object]$rectangle1, [object]$rectangle2) {
        return [RectangleCollisionUtil]::isCollision_8($rectangle1.x, $rectangle1.y, [JR]::i32($rectangle1.x + $rectangle1.width), [JR]::i32($rectangle1.y + $rectangle1.height), $rectangle2.x, $rectangle2.y, [JR]::i32($rectangle2.x + $rectangle2.width), [JR]::i32($rectangle2.y + $rectangle2.height))
        return $null
    }
    static [object] isCollision_8($rectX1, $rectY1, $rectX2, $rectY2, $rect2X1, $rect2Y1, $rect2X2, $rect2Y2) {
        if ((((($rect2X1 -ge $rectX2) -or ($rect2Y1 -ge $rectY2)) -or ($rect2X2 -le $rectX1)) -or ($rect2Y2 -le $rectY1))) {
            return $false
        } else {
            return $true
        }
        return $null
    }
}


