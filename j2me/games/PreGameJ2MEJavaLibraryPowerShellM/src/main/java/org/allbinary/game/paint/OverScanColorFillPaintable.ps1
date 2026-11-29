# Generated Code Do Not Modify
# package org.allbinary.game.paint

class OverScanColorFillPaintable : ColorFillPaintable {

    [void] initFields_OverScanColorFillPaintable() {
    }
    [object] jinit_OverScanColorFillPaintable_1($basicColor_l) {
        $this.jinit_ColorFillPaintable_1($basicColor_l)
        $this.initFields_OverScanColorFillPaintable()
        return $this
    }
    [void] paint_1($graphics) {
        $graphics.setColor_1($this.colorP)
        $graphics.fillRect_4([JR]::i32(-$graphics.getClipX_0()), [JR]::i32(-$graphics.getClipY_0()), [JR]::i32($this.displayInfoSingleton.getLastWidth_0() + ([JR]::imul($graphics.getClipX_0(), 2))), [JR]::i32($this.displayInfoSingleton.getLastHeight_0() + ([JR]::imul($graphics.getClipY_0(), 2))))
    }
}


