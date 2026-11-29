# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class GameCanvasNonBotPaintable : Paintable {
    [object] $gameCanvas = $null

    [void] initFields_GameCanvasNonBotPaintable() {
    }
    [object] jinit_GameCanvasNonBotPaintable_1($gameCanvas_l) {
        $this.jinit_Paintable_0()
        $this.initFields_GameCanvasNonBotPaintable()
        $this.gameCanvas = $gameCanvas_l
        return $this
    }
    [void] paint_1($graphics) {
        $this.gameCanvas.nonBotPaint_1($graphics)
    }
}


