# Generated Code Do Not Modify
# package org.allbinary.game.tick

class OptimizedTickableLayerProcessor : LayerProcessor {

    [void] initFields_OptimizedTickableLayerProcessor() {
    }
    [object] jinit_OptimizedTickableLayerProcessor_0() {
        $this.jinit_LayerProcessor_1([OptimizedTickableLayerManager]::new().jinit_OptimizedTickableLayerManager_0())
        $this.initFields_OptimizedTickableLayerProcessor()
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


