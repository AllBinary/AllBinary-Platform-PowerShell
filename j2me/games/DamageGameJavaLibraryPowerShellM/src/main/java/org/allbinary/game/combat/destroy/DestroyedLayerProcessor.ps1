# Generated Code Do Not Modify
# package org.allbinary.game.combat.destroy

class DestroyedLayerProcessor : BasicLayerProcessor {
    static [object] $DESTROYED_LAYER_PROCESSOR = $null

    static DestroyedLayerProcessor() {
        [DestroyedLayerProcessor]::DESTROYED_LAYER_PROCESSOR = [BasicLayerProcessor]::NULL_LAYER_PROCESSOR
    }

    [void] initFields_DestroyedLayerProcessor() {
    }
    [object] jinit_DestroyedLayerProcessor_0() {
        $this.jinit_BasicLayerProcessor_0()
        $this.initFields_DestroyedLayerProcessor()
        return $this
    }
    static [void] init_0() {
        [DestroyedLayerProcessor]::DESTROYED_LAYER_PROCESSOR = [DestroyedLayerProcessor]::new().jinit_DestroyedLayerProcessor_0()
    }
    static [object] getInstance_0() {
        return [DestroyedLayerProcessor]::DESTROYED_LAYER_PROCESSOR
        return $null
    }
    [void] process_1($allBinaryLayerManager) {
        $list_l = $this.getList_0()
        $size = $list_l.size_0()
        $destroyedEventHandler = [DestroyedEventHandler]::getInstance_0()
        $destroyEventCircularStaticPool = [DestroyEventCircularStaticPool]::getInstance_0()
        $destroyedEvent = $null
        $layerInterface = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $layerInterfaceCanBeNull = $list_l.objectArray[$index]
            if ((-not [JR]::isNull($layerInterfaceCanBeNull))) {
                $layerInterface = $layerInterfaceCanBeNull
                $allBinaryLayerManager.remove_1($layerInterface)
                $destroyedEvent = $destroyEventCircularStaticPool.getInstanceForLayer_1($layerInterface)
                $destroyedEventHandler.fireEvent_1($destroyedEvent)
            } else {
                $commonStrings = [CommonStrings]::getInstance_0()
            }
        }
        $list_l.clear_0()
    }
}


