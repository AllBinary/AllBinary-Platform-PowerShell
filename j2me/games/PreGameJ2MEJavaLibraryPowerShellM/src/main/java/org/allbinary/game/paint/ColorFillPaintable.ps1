# Generated Code Do Not Modify
# package org.allbinary.game.paint

class ColorFillPaintable : ColorFillBasePaintable {
    [object] $displayInfoSingleton = $null

    [void] initFields_ColorFillPaintable() {
        $this.displayInfoSingleton = [DisplayInfoSingleton]::getInstance_0()
    }
    [object] jinit_ColorFillPaintable_1($basicColor_l) {
        $this.jinit_ColorFillBasePaintable_1($basicColor_l)
        $this.initFields_ColorFillPaintable()
        return $this
    }
    [void] paint_1($graphics) {
        $graphics.setColor_1($this.colorP)
        $graphics.fillRect_4(0, 0, $this.displayInfoSingleton.getLastWidth_0(), $this.displayInfoSingleton.getLastHeight_0())
    }
}


