# Generated Code Do Not Modify
# package org.allbinary.game.input

class GameInputLayerProcessor : LayerProcessor {

    [void] initFields_GameInputLayerProcessor() {
    }
    [object] jinit_GameInputLayerProcessor_0() {
        $this.jinit_LayerProcessor_1([GameInputLayerManager]::new().jinit_GameInputLayerManager_0())
        $this.initFields_GameInputLayerProcessor()
        return $this
    }
    [void] processAt_3($allBinaryLayerManager, $layerInterface, $index) {
        $gameInputInterface = $layerInterface
        $gameInputInterface.processInput_1($allBinaryLayerManager)
    }
    [object] isProcessorLayer_1($layerInterface) {
        if ($layerInterface.implmentsGameInputInterface_0()) {
            return $true
        } else {
            return $false
        }
        return $null
    }
}


