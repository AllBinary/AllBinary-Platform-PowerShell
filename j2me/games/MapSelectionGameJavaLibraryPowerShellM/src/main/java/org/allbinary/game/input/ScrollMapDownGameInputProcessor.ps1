# Generated Code Do Not Modify
# package org.allbinary.game.input

class ScrollMapDownGameInputProcessor : ScrollMapGameInputProcessor {

    [void] initFields_ScrollMapDownGameInputProcessor() {
    }
    [object] jinit_ScrollMapDownGameInputProcessor_1($scrollMapPlayerGameInput_l) {
        $this.jinit_ScrollMapGameInputProcessor_1($scrollMapPlayerGameInput_l)
        $this.initFields_ScrollMapDownGameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.scrollMapPlayerGameInput.down_0()
    }
}


