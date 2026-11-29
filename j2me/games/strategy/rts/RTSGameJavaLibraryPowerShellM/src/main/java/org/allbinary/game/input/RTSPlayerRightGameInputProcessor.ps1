# Generated Code Do Not Modify
# package org.allbinary.game.input

class RTSPlayerRightGameInputProcessor : RTSPlayerGameInputProcessor {

    [void] initFields_RTSPlayerRightGameInputProcessor() {
    }
    [object] jinit_RTSPlayerRightGameInputProcessor_1($rtsPlayerGameInput_l) {
        $this.jinit_RTSPlayerGameInputProcessor_1($rtsPlayerGameInput_l)
        $this.initFields_RTSPlayerRightGameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.rtsPlayerGameInput.right_0()
    }
}


