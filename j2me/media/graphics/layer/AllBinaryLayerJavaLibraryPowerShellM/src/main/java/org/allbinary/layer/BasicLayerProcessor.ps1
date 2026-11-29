# Generated Code Do Not Modify
# package org.allbinary.layer

class BasicLayerProcessor : JObject {
    [object] $logUtil = $null
    [object] $list = $null
    static [object] $NULL_LAYER_PROCESSOR = $null

    static BasicLayerProcessor() {
        [BasicLayerProcessor]::NULL_LAYER_PROCESSOR = [BasicLayerProcessor]::new().jinit_BasicLayerProcessor_0()
    }

    [void] initFields_BasicLayerProcessor() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_BasicLayerProcessor_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicLayerProcessor()
        return $this
    }
    [void] add_1($layerInterface) {
        if ((-not $this.list.contains_1($layerInterface))) {
            $this.list.add_1($layerInterface)
        }
    }
    [void] process_1($allBinaryLayerManager) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1([CommonStrings]::getInstance_0().NOT_IMPLEMENTED))
    }
    [object] getList_0() {
        return $this.list
        return $null
    }
}


