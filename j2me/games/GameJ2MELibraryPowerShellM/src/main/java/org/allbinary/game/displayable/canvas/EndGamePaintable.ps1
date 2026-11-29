# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class EndGamePaintable : Paintable {
    [object] $gameCanvas = $null

    [void] initFields_EndGamePaintable() {
    }
    [object] jinit_EndGamePaintable_1($gameCanvas_l) {
        $this.jinit_Paintable_0()
        $this.initFields_EndGamePaintable()
        $this.gameCanvas = $gameCanvas_l
        return $this
    }
    [void] paint_1($graphics) {
        $this.gameCanvas.paintGameOver_1($graphics)
    }
}


