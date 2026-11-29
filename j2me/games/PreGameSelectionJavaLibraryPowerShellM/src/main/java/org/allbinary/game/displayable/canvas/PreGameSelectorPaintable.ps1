# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class PreGameSelectorPaintable : InitUpdatePaintable {
    [object] $title = $null
    [object] $canvasDrawLineString = $null
    [object] $preGameScrollSelectionForm = $null

    [void] initFields_PreGameSelectorPaintable() {
    }
    [object] jinit_PreGameSelectorPaintable_2($title_l, $preGameScrollSelectionForm_l) {
        $this.jinit_InitUpdatePaintable_0()
        $this.initFields_PreGameSelectorPaintable()
        $this.title = $title_l
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $this.canvasDrawLineString = [CanvasDrawLineString]::new().jinit_CanvasDrawLineString_2($displayInfo.getLastHalfWidth_0(), 0)
        $this.preGameScrollSelectionForm = $preGameScrollSelectionForm_l
        return $this
    }
    [void] update_0() {
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $this.canvasDrawLineString = [CanvasDrawLineString]::new().jinit_CanvasDrawLineString_2($displayInfo.getLastHalfWidth_0(), 0)
    }
    [void] paint_1($graphics) {
        $graphics.setColor_1([BasicColorFactory]::getInstance_0().WHITE.intValue_0())
        $this.canvasDrawLineString.paint_3($graphics, $this.title, 0)
        $this.getPreGameSelectionForm_0().paint_1($graphics)
    }
    [object] getPreGameSelectionForm_0() {
        return $this.preGameScrollSelectionForm
        return $null
    }
}


