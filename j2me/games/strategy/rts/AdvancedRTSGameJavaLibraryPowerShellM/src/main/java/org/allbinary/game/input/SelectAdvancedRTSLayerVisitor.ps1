# Generated Code Do Not Modify
# package org.allbinary.game.input

class SelectAdvancedRTSLayerVisitor : Visitor {
    [object] $selectedRTSLayersPlayerGameInput = $null

    [void] initFields_SelectAdvancedRTSLayerVisitor() {
    }
    [object] jinit_SelectAdvancedRTSLayerVisitor_1($selectedRTSLayersPlayerGameInput_l) {
        $this.jinit_Visitor_0()
        $this.initFields_SelectAdvancedRTSLayerVisitor()
        $this.selectedRTSLayersPlayerGameInput = $selectedRTSLayersPlayerGameInput_l
        return $this
    }
    [object] visit_1($anyType) {
        $selectedLayer = $anyType
        if (((-not [JR]::eq($selectedLayer, [CollidableDestroyableDamageableLayer]::getNullInstance_0())) -and ($selectedLayer.getType_0() -eq [BuildingLayer]::getStaticType_0()))) {
            $rtsGameLayer = $selectedLayer
            $assignWaypointsUtil = [AssignWaypointsUtil]::getInstance_0()
            $list = $this.selectedRTSLayersPlayerGameInput.getSelectedBasicArrayList_0()
            $currentRTSLayer = $null
            $unitLayer = $null
            $index = [JR]::i32($list.size_0() - 1)
            for (; ($index -ge 0); $index--) {
                $currentRTSLayer = $list.get_1($index)
                if (($currentRTSLayer.getType_0() -eq [UnitLayer]::getStaticType_0())) {
                    $unitLayer = $currentRTSLayer
                    $unitLayer.setParentLayer_1($rtsGameLayer)
                    $assignWaypointsUtil.set_2($unitLayer, $rtsGameLayer)
                }
            }
        }
        return [NullUtil]::getInstance_0().NULL_OBJECT
        return $null
    }
}


