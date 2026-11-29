# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class InitGameProcessor : Processor {
    [object] $gameCanvas = $null

    [void] initFields_InitGameProcessor() {
    }
    [object] jinit_InitGameProcessor_1($gameCanvas_l) {
        $this.jinit_Processor_0()
        $this.initFields_InitGameProcessor()
        $this.gameCanvas = $gameCanvas_l
        return $this
    }
    [void] process_0() {
        if ([ProgressCanvasFactory]::getInstance_0().isInGame_0()) {
            $this.gameCanvas.setProcessGameProcessorInit_0()
        }
    }
}


