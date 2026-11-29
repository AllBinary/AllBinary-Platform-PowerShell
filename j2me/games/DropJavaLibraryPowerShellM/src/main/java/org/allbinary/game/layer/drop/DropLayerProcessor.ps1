# Generated Code Do Not Modify
# package org.allbinary.game.layer.drop

class DropLayerProcessor : BasicLayerProcessor {
    static [object] $LAYER_PROCESSOR = $null

    static DropLayerProcessor() {
        [DropLayerProcessor]::LAYER_PROCESSOR = [DropLayerProcessor]::new().jinit_DropLayerProcessor_0()
    }

    [void] initFields_DropLayerProcessor() {
    }
    [object] jinit_DropLayerProcessor_0() {
        $this.jinit_BasicLayerProcessor_0()
        $this.initFields_DropLayerProcessor()
        return $this
    }
    static [object] getInstance_0() {
        return [DropLayerProcessor]::LAYER_PROCESSOR
        return $null
    }
    [void] process_1($allBinaryLayerManager) {
        $list_l = $this.getList_0()
        $size = $list_l.size_0()
        $layerInterface = $null
        $dropLayerInterface = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $layerInterface = $list_l.objectArray[$index]
            $dropLayerInterface = $layerInterface
            $layerInterface = $dropLayerInterface.getDroppedLayer_0()
            $allBinaryLayerManager.append_1($layerInterface)
        }
        $list_l.clear_0()
    }
}


