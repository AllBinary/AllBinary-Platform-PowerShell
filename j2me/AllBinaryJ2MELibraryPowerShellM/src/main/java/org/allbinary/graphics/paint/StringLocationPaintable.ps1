# Generated Code Do Not Modify
# package org.allbinary.graphics.paint

class StringLocationPaintable : LocationPaintable {
    [object] $value = $null

    [void] initFields_StringLocationPaintable() {
    }
    [object] jinit_StringLocationPaintable_1($value_l) {
        $this.jinit_LocationPaintable_0()
        $this.initFields_StringLocationPaintable()
        $this.value = $value_l
        return $this
    }
    [void] paintXY_3($graphics, $x, $y) {
        $graphics.drawString_4($this.value, $x, $y, 0)
    }
}


