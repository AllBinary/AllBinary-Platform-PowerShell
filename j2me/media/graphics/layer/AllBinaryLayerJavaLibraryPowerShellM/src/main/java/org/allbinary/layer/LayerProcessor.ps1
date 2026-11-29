# Generated Code Do Not Modify
# package org.allbinary.layer

class LayerProcessor : JObject {
    static [string] $jinterfaces = ' LayerProcessorInterface '
    [object] $commonStrings = $null
    [object] $layerManager = $null

    [void] initFields_LayerProcessor() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_LayerProcessor_1($layerManager_l) {
        $this.jinit_JObject_0()
        $this.initFields_LayerProcessor()
        $this.layerManager = $layerManager_l
        return $this
    }
    [void] processAt_3($allBinaryLayerManager, $layerInterface, $index) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
    }
    [object] isProcessorLayer_1($layerInterface) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
        return $null
    }
    [object] getLayerManager_0() {
        return $this.layerManager
        return $null
    }
    [void] process_1($allBinaryLayerManager) {
        $layerManager_l = $this.getLayerManager_0()
        $size = $layerManager_l.getSize_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.processAt_3($allBinaryLayerManager, $layerManager_l.getLayerAt_1($index), $index)
        }
    }
}


