# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class EndLevelIntermissionProcessor : Processor {
    [object] $gameCanvas = $null

    [void] initFields_EndLevelIntermissionProcessor() {
    }
    [object] jinit_EndLevelIntermissionProcessor_1($gameCanvas_l) {
        $this.jinit_Processor_0()
        $this.initFields_EndLevelIntermissionProcessor()
        $this.gameCanvas = $gameCanvas_l
        return $this
    }
    [void] process_0() {
        $this.gameCanvas.processEndLevelIntermissionGameState_0()
    }
}


