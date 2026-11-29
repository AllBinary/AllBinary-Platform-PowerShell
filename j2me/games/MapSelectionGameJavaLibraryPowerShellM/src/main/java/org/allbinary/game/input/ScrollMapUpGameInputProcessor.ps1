# Generated Code Do Not Modify
# package org.allbinary.game.input

class ScrollMapUpGameInputProcessor : ScrollMapGameInputProcessor {

    [void] initFields_ScrollMapUpGameInputProcessor() {
    }
    [object] jinit_ScrollMapUpGameInputProcessor_1($scrollMapPlayerGameInput_l) {
        $this.jinit_ScrollMapGameInputProcessor_1($scrollMapPlayerGameInput_l)
        $this.initFields_ScrollMapUpGameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.scrollMapPlayerGameInput.up_0()
    }
}


