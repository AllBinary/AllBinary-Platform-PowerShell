# Generated Code Do Not Modify
# package org.allbinary.graphics

class CustomGPoint : GPoint {
    [object] $cx = 0
    [object] $cy = 0
    [object] $cz = 0
    static [object] $NULL_CUSTOM_POINT = $null

    static CustomGPoint() {
        [CustomGPoint]::NULL_CUSTOM_POINT = [CustomGPoint]::new().jinit_CustomGPoint_3(0, 0, 0)
    }

    [void] initFields_CustomGPoint() {
    }
    static [object] getInstance_1($point) {
        return [CustomGPoint]::new().jinit_CustomGPoint_3($point.getX_0(), $point.getY_0(), $point.getZ_0())
        return $null
    }
    static [object] getInstance3_2($x_l, $y_l) {
        return [CustomGPoint]::new().jinit_CustomGPoint_3($x_l, $y_l, 3)
        return $null
    }
    [object] jinit_CustomGPoint_3($x_l, $y_l, $z_l) {
        $this.jinit_GPoint_3($x_l, $y_l, $z_l)
        $this.initFields_CustomGPoint()
        return $this
    }
    [void] setX_1($x_l) {
        $this.cx = $x_l
    }
    [object] getX_0() {
        return $this.cx
        return $null
    }
    [void] setY_1($y_l) {
        $this.cy = $y_l
    }
    [object] getY_0() {
        return $this.cy
        return $null
    }
    [void] setZ_1($z_l) {
        $this.cz = $z_l
    }
    [object] getZ_0() {
        return $this.cz
        return $null
    }
}


