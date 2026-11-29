# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class GameCanvasPaintHelper : ProcessPaintable {
    [object] $gameCanvas = $null

    [void] initFields_GameCanvasPaintHelper() {
    }
    [object] jinit_GameCanvasPaintHelper_1($gameCanvas_l) {
        $this.jinit_ProcessPaintable_0()
        $this.initFields_GameCanvasPaintHelper()
        $this.gameCanvas = $gameCanvas_l
        return $this
    }
    [void] process_0() {
    }
    [void] paint_1($graphics) {
        $this.gameCanvas.draw_1($graphics)
    }
}


