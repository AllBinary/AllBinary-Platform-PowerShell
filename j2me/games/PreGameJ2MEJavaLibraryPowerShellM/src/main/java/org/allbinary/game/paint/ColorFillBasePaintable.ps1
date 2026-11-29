# Generated Code Do Not Modify
# package org.allbinary.game.paint

class ColorFillBasePaintable : Paintable {
    static [string] $jinterfaces = ' ColorCompositeInterface '
    [object] $basicColor = $null
    [object] $colorP = 0

    [void] initFields_ColorFillBasePaintable() {
        $this.basicColor = [BasicColorFactory]::getInstance_0().WHITE
    }
    [object] jinit_ColorFillBasePaintable_1($basicColor_l) {
        $this.jinit_Paintable_0()
        $this.initFields_ColorFillBasePaintable()
        $this.setBasicColorP_1($basicColor_l)
        return $this
    }
    [void] setBasicColorP_1($basicColor_l) {
        $this.basicColor = $basicColor_l
        $this.setColor_1($this.getBasicColorP_0().intValue_0())
    }
    [object] getBasicColorP_0() {
        return $this.basicColor
        return $null
    }
    [object] getColor_0() {
        return $this.colorP
        return $null
    }
    [void] setColor_1($color) {
        $this.colorP = $color
    }
    [void] paint_1($graphics) {
    }
}


