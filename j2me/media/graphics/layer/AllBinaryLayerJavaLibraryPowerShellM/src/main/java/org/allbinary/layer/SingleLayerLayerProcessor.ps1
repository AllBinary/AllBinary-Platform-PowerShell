# Generated Code Do Not Modify
# package org.allbinary.layer

class SingleLayerLayerProcessor : LayerProcessor {

    [void] initFields_SingleLayerLayerProcessor() {
    }
    [object] jinit_SingleLayerLayerProcessor_0() {
        $this.jinit_LayerProcessor_1([SingleLayerLayerManager]::new().jinit_SingleLayerLayerManager_0())
        $this.initFields_SingleLayerLayerProcessor()
        return $this
    }
    [void] process_1($allBinaryLayerManager) {
        $layerManager_l = $this.getLayerManager_0()
        $this.processAt_3($allBinaryLayerManager, $layerManager_l.getLayerAt_1(0), 0)
    }
}


