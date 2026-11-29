# Generated Code Do Not Modify
# package org.allbinary.layer

class AllBinaryLayerManager : LayerManager {
    [object] $layerManagerEventHandler = $null
    [object] $createLayerManagerEvent = $null
    [object] $deleteLayerManagerEvent = $null
    [object] $basicLayerProcessorArray = $null

    [void] initFields_AllBinaryLayerManager() {
        $this.layerManagerEventHandler = [LayerManagerEventHandler]::getInstance_0()
        $this.createLayerManagerEvent = [LayerManagerEvent]::new().jinit_LayerManagerEvent_2($this, $this.layerManagerEventHandler.CREATE)
        $this.deleteLayerManagerEvent = [LayerManagerEvent]::new().jinit_LayerManagerEvent_2($this, $this.layerManagerEventHandler.DELETE)
        $this.basicLayerProcessorArray = [object[]]::new(0)
    }
    [object] jinit_AllBinaryLayerManager_0() {
        $this.jinit_LayerManager_1([LayerManagerNoDebug]::getInstance_0())
        $this.initFields_AllBinaryLayerManager()
        return $this
    }
    [object] getLayerProcessorArray_0() {
        return $this.basicLayerProcessorArray
        return $null
    }
    [void] setLayerProcessorArray_1($layerProcessorArray) {
        $this.basicLayerProcessorArray = $layerProcessorArray
    }
    [void] log_0() {
        $size = $this.basicLayerProcessorArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $layerProcessorInterface = $this.basicLayerProcessorArray[$index]
        }
    }
    [void] append_1($layerInterface) {
        if ((-not $this.contains_1($layerInterface))) {
            $this.appendProcessors_1($layerInterface)
            ([LayerManager]$this).append_1($layerInterface)
        }
    }
    [void] appendAt_2($layerInterface, $index) {
        if ((-not $this.contains_1($layerInterface))) {
            $this.appendProcessors_1($layerInterface)
            ([LayerManager]$this).appendAt_2($layerInterface, $index)
        }
    }
    [void] appendProcessors_1($layerInterface) {
        $this.createLayerManagerEvent.setLayerInterface_1($layerInterface)
        $this.layerManagerEventHandler.fireEvent_1($this.createLayerManagerEvent)
        $layerProcessorInterface = $null
        $index = $this.basicLayerProcessorArray.Length
        for (; ((--$index) -ge 0); ) {
            $layerProcessorInterface = $this.basicLayerProcessorArray[$index]
            if ($layerProcessorInterface.isProcessorLayer_1($layerInterface)) {
                $layerProcessorInterface.getLayerManager_0().append_1($layerInterface)
            }
        }
    }
    [void] remove_1($layerInterface) {
        $this.deleteLayerManagerEvent.setLayerInterface_1($layerInterface)
        $this.layerManagerEventHandler.fireDeleteEvent_1($this.deleteLayerManagerEvent)
        $layerProcessorInterface = $null
        $index = $this.basicLayerProcessorArray.Length
        for (; ((--$index) -ge 0); ) {
            $layerProcessorInterface = $this.basicLayerProcessorArray[$index]
            $layerProcessorInterface.getLayerManager_0().remove_1($layerInterface)
        }
        ([LayerManager]$this).remove_1($layerInterface)
    }
    [void] process_0() {
        $layerProcessorInterface = $null
        $size = $this.basicLayerProcessorArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $layerProcessorInterface = $this.basicLayerProcessorArray[$index]
            $layerProcessorInterface.process_1($this)
        }
    }
    [void] cleanup_0() {
        $layerProcessorInterface = $null
        $size = $this.basicLayerProcessorArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $layerProcessorInterface = $this.basicLayerProcessorArray[$index]
            $layerProcessorInterface.getLayerManager_0().cleanup_0()
        }
        ([LayerManager]$this).cleanup_0()
    }
}


