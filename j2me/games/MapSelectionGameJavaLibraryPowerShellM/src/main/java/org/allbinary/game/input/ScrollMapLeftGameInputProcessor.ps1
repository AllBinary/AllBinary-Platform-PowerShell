# Generated Code Do Not Modify
# package org.allbinary.game.input

class ScrollMapLeftGameInputProcessor : ScrollMapGameInputProcessor {

    [void] initFields_ScrollMapLeftGameInputProcessor() {
    }
    [object] jinit_ScrollMapLeftGameInputProcessor_1($scrollMapPlayerGameInput_l) {
        $this.jinit_ScrollMapGameInputProcessor_1($scrollMapPlayerGameInput_l)
        $this.initFields_ScrollMapLeftGameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.scrollMapPlayerGameInput.left_0()
    }
}


