# Generated Code Do Not Modify
# package org.allbinary.ai

class OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer : LayerProcessor {

    [void] initFields_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer() {
    }
    [object] jinit_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_0() {
        $this.jinit_LayerProcessor_1([OptimizedArtificialIntelligenceLayerManager]::new().jinit_OptimizedArtificialIntelligenceLayerManager_0())
        $this.initFields_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer()
        return $this
    }
    [void] processAt_3($allBinaryLayerManager, $layerInterface, $index) {
        $artificialIntelligenceCompositeInterface = $layerInterface
        $artificialIntelligenceCompositeInterface.getArtificialIntelligenceInterface_0().processAI_1($allBinaryLayerManager)
    }
    [object] isProcessorLayer_1($layerInterface) {
        if ($layerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
            return $true
        } else {
            return $false
        }
        return $null
    }
}


