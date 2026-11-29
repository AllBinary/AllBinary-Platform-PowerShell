# Generated Code Do Not Modify
# package org.allbinary.graphics

class Rectangle : JObject {
    [object] $point = $null
    [object] $width = 0
    [object] $height = 0

    [void] initFields_Rectangle() {
    }
    [object] jinit_Rectangle_3($point_l, $width_l, $height_l) {
        $this.jinit_JObject_0()
        $this.initFields_Rectangle()
        $this.point = $point_l
        $this.width = $width_l
        $this.height = $height_l
        return $this
    }
    [object] getPoint_0() {
        return $this.point
        return $null
    }
    [void] setPoint_1($point_l) {
        $this.point = $point_l
    }
    [object] getMaxX_0() {
        return [JR]::i32($this.point.getX_0() + $this.width)
        return $null
    }
    [object] getMaxY_0() {
        return [JR]::i32($this.point.getY_0() + $this.height)
        return $null
    }
    [object] getWidth_0() {
        return $this.width
        return $null
    }
    [void] setWidth_1($width_l) {
        $this.width = $width_l
    }
    [object] getHeight_0() {
        return $this.height
        return $null
    }
    [void] setHeight_1($height_l) {
        $this.height = $height_l
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.getPoint_0().toString_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $stringBuffer.append_1([CommonLabels]::getInstance_0().WIDTH_LABEL)
        $stringBuffer.appendint_1($this.getWidth_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $stringBuffer.append_1([CommonLabels]::getInstance_0().HEIGHT_LABEL)
        $stringBuffer.appendint_1($this.getHeight_0())
        $stringBuffer.append_1(' MaxX: ')
        $stringBuffer.appendint_1($this.getMaxX_0())
        $stringBuffer.append_1(' MaxY: ')
        $stringBuffer.appendint_1($this.getMaxY_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


