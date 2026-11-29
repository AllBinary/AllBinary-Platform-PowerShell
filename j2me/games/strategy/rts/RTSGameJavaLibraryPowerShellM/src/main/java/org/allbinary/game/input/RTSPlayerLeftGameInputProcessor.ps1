# Generated Code Do Not Modify
# package org.allbinary.game.input

class RTSPlayerLeftGameInputProcessor : RTSPlayerGameInputProcessor {

    [void] initFields_RTSPlayerLeftGameInputProcessor() {
    }
    [object] jinit_RTSPlayerLeftGameInputProcessor_1($rtsPlayerGameInput_l) {
        $this.jinit_RTSPlayerGameInputProcessor_1($rtsPlayerGameInput_l)
        $this.initFields_RTSPlayerLeftGameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.rtsPlayerGameInput.left_0()
    }
}


