# Generated Code Do Not Modify
# package org.allbinary.game.input

class RTSPlayerFireGameInputProcessor : RTSPlayerGameInputProcessor {

    [void] initFields_RTSPlayerFireGameInputProcessor() {
    }
    [object] jinit_RTSPlayerFireGameInputProcessor_1($rtsPlayerGameInput_l) {
        $this.jinit_RTSPlayerGameInputProcessor_1($rtsPlayerGameInput_l)
        $this.initFields_RTSPlayerFireGameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.rtsPlayerGameInput.addForRemoval_1($gameKeyEvent)
    }
}


