# Generated Code Do Not Modify
# package org.allbinary.graphics

class GPoint : JObject {
    [object] $x = 0
    [object] $y = 0
    [object] $z = 0
    static [object] $POINT_LABEL = 'Point: '

    [void] initFields_GPoint() {
    }
    static [object] getInstance_1($point) {
        return [GPoint]::new().jinit_GPoint_3($point.getX_0(), $point.getY_0(), $point.getZ_0())
        return $null
    }
    [object] jinit_GPoint_3($x_l, $y_l, $z_l) {
        $this.jinit_JObject_0()
        $this.initFields_GPoint()
        $this.x = $x_l
        $this.y = $y_l
        $this.z = $z_l
        return $this
    }
    [object] getX_0() {
        return $this.x
        return $null
    }
    [object] getY_0() {
        return $this.y
        return $null
    }
    [object] getZ_0() {
        return $this.z
        return $null
    }
    [object] getRawX_0() {
        return $this.x
        return $null
    }
    [object] getRawY_0() {
        return $this.y
        return $null
    }
    [object] getRawZ_0() {
        return $this.z
        return $null
    }
    [object] toString_0() {
        return [GPoint]::toStringStatic_3($this.getX_0(), $this.getY_0(), $this.getZ_0())
        return $null
    }
    static [object] toStringStatic_3($x_l, $y_l, $z_l) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $positionStrings = [PositionStrings]::getInstance_0()
        $stringBuffer.append_1([GPoint]::POINT_LABEL)
        $stringBuffer.append_1($positionStrings.X_LABEL)
        $stringBuffer.appendint_1($x_l)
        $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $stringBuffer.append_1($positionStrings.Y_LABEL)
        $stringBuffer.appendint_1($y_l)
        $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $stringBuffer.append_1($positionStrings.Z_LABEL)
        $stringBuffer.appendint_1($z_l)
        return $stringBuffer.toString_0()
        return $null
    }
}


