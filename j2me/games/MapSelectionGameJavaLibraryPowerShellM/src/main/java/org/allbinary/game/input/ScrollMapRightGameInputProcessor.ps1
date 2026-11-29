# Generated Code Do Not Modify
# package org.allbinary.game.input

class ScrollMapRightGameInputProcessor : ScrollMapGameInputProcessor {

    [void] initFields_ScrollMapRightGameInputProcessor() {
    }
    [object] jinit_ScrollMapRightGameInputProcessor_1($scrollMapPlayerGameInput_l) {
        $this.jinit_ScrollMapGameInputProcessor_1($scrollMapPlayerGameInput_l)
        $this.initFields_ScrollMapRightGameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.scrollMapPlayerGameInput.right_0()
    }
}


