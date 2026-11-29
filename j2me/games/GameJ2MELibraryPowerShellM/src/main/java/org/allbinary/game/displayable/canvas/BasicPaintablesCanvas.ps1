# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class BasicPaintablesCanvas : GameCommandCanvas {
    [object] $paintableArray = $null
    [object] $colorFillPaintable = $null

    [void] initFields_BasicPaintablesCanvas() {
    }
    [object] jinit_BasicPaintablesCanvas_4($cmdListener, $name_l, $allBinaryGameLayerManager, $paintableArray_l) {
        $this.jinit_GameCommandCanvas_4($cmdListener, $name_l, $allBinaryGameLayerManager.getBackgroundBasicColor_0(), $allBinaryGameLayerManager.getForegroundBasicColor_0())
        $this.initFields_BasicPaintablesCanvas()
        $this.paintableArray = $paintableArray_l
        $this.colorFillPaintable = [ColorFillPaintableFactory]::getInstance_0().getInstance_2($allBinaryGameLayerManager.getBackgroundBasicColor_0(), $false)
        return $this
    }
    [void] paint_1($graphics) {
        $this.colorFillPaintable.paint_1($graphics)
        $graphics.setColor_1($this.foregroundColor)
        $index = [JR]::i32($this.paintableArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            $this.paintableArray[$index].paint_1($graphics)
        }
        ([GameCommandCanvas]$this).paint_1($graphics)
    }
}


