# Generated Code Do Not Modify
# package org.allbinary.game.input

class OptimizedGameInputLayerProcessorForCollidableLayer : LayerProcessor {

    [void] initFields_OptimizedGameInputLayerProcessorForCollidableLayer() {
    }
    [object] jinit_OptimizedGameInputLayerProcessorForCollidableLayer_0() {
        $this.jinit_LayerProcessor_1([OptimizedGameInputLayerManager]::new().jinit_OptimizedGameInputLayerManager_0())
        $this.initFields_OptimizedGameInputLayerProcessorForCollidableLayer()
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


