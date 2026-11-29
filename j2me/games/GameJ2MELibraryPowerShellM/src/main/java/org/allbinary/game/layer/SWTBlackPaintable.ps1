# Generated Code Do Not Modify
# package org.allbinary.game.layer

class SWTBlackPaintable : Paintable {
    [object] $basicSetColorUtil = $null
    [object] $BLACK = $null

    [void] initFields_SWTBlackPaintable() {
        $this.basicSetColorUtil = [BasicColorSetUtil]::getInstance_0()
        $this.BLACK = [BasicColorFactory]::getInstance_0().BLACK
    }

    [object] jinit_SWTBlackPaintable_0() {
        $this.jinit_Paintable_0()
        $this.initFields_SWTBlackPaintable()
        return $this
    }
    [void] paint_1($graphics) {
        $this.basicSetColorUtil.setBasicColorP_2($graphics, $this.BLACK)
    }
}


