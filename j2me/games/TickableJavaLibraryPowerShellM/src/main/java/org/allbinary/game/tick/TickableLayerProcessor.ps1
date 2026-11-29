# Generated Code Do Not Modify
# package org.allbinary.game.tick

class TickableLayerProcessor : LayerProcessor {

    [void] initFields_TickableLayerProcessor() {
    }
    [object] jinit_TickableLayerProcessor_0() {
        $this.jinit_LayerProcessor_1([TickableLayerManager]::new().jinit_TickableLayerManager_0())
        $this.initFields_TickableLayerProcessor()
        return $this
    }
    [void] processAt_3($allBinaryLayerManager, $layerInterface, $index) {
        $tickableInterface = $layerInterface
        $tickableInterface.processTick_1($allBinaryLayerManager)
    }
    [object] isProcessorLayer_1($layerInterface) {
        if ($layerInterface.implmentsTickableInterface_0()) {
            return $true
        } else {
            return $false
        }
        return $null
    }
}


