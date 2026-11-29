# Generated Code Do Not Modify
# package org.allbinary.ai

class ArtificialIntelligenceLayerProcessor : LayerProcessor {

    [void] initFields_ArtificialIntelligenceLayerProcessor() {
    }
    [object] jinit_ArtificialIntelligenceLayerProcessor_0() {
        $this.jinit_LayerProcessor_1([ArtificialIntelligenceLayerManager]::new().jinit_ArtificialIntelligenceLayerManager_0())
        $this.initFields_ArtificialIntelligenceLayerProcessor()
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


