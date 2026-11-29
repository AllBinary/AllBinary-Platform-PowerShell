# Generated Code Do Not Modify
# package org.allbinary.game.input

class SelectedRTSLayersPlayerDowngradeGameInputProcessor : SelectedRTSLayersPlayerGameInputProcessor {

    [void] initFields_SelectedRTSLayersPlayerDowngradeGameInputProcessor() {
    }
    [object] jinit_SelectedRTSLayersPlayerDowngradeGameInputProcessor_1($selectedRTSLayersPlayerGameInput_l) {
        $this.jinit_SelectedRTSLayersPlayerGameInputProcessor_1($selectedRTSLayersPlayerGameInput_l)
        $this.initFields_SelectedRTSLayersPlayerDowngradeGameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.selectedRTSLayersPlayerGameInput.downgrade_0()
    }
}


