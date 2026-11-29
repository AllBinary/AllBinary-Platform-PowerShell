# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class GameProcessor : Processor {
    [object] $gameCanvas = $null

    [void] initFields_GameProcessor() {
    }
    [object] jinit_GameProcessor_1($gameCanvas_l) {
        $this.jinit_Processor_0()
        $this.initFields_GameProcessor()
        $this.gameCanvas = $gameCanvas_l
        return $this
    }
    [void] process_0() {
        $this.gameCanvas.processPlayingGame_0()
    }
}


