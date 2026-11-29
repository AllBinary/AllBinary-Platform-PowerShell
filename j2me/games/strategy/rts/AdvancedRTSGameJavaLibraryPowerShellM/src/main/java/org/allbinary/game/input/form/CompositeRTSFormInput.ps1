# Generated Code Do Not Modify
# package org.allbinary.game.input.form

class CompositeRTSFormInput : RTSFormInput {
    [object] $rtsFormInputArray = $null
    [object] $itemIndex = $null
    [object] $isPrimaryWaypointCreator = $false

    [void] initFields_CompositeRTSFormInput() {
    }
    [object] jinit_CompositeRTSFormInput_3($groupInterface, $isPrimaryWaypointCreator_l, $itemIndex_l) {
        $this.jinit_RTSFormInput_1($groupInterface)
        $this.initFields_CompositeRTSFormInput()
        $this.itemIndex = $itemIndex_l
        $this.isPrimaryWaypointCreator = $isPrimaryWaypointCreator_l
        $this.rtsFormInputArray = [object[]]::new(2)
        $this.rtsFormInputArray[0] = [WaypointRTSFormInput]::new().jinit_WaypointRTSFormInput_2($this.groupInterfaceArray, $isPrimaryWaypointCreator_l)
        $this.rtsFormInputArray[1] = [UnitRTSFormInput]::new().jinit_UnitRTSFormInput_1($this.groupInterfaceArray)
        return $this
    }
    [void] setAllBinaryGameLayerManager_1($allBinaryGameLayerManager) {
        ([RTSFormInput]$this).setAllBinaryGameLayerManager_1($allBinaryGameLayerManager)
        $geographicMapCompositeInterface = $allBinaryGameLayerManager
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        $size = $this.rtsFormInputArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.rtsFormInputArray[$index].setAllBinaryGameLayerManager_1($allBinaryGameLayerManager)
        }
    }
    [void] processAtPoint_4($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point) {
        $scrollSelectionForm = $rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0()
        $index = $scrollSelectionForm.getSelectedIndexForPoint_1($point)
        if (($this.isStickyItemSelected_0() -and ([JR]::eq($associatedRtsLayer, [CollidableDestroyableDamageableLayer]::getNullInstance_0())))) {
            if (($this.getSelectedStickyItemIndex_0() -le $this.itemIndex[0])) {
                $this.rtsFormInputArray[0].processAtPoint_4($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point)
            }
        } elseif (($index -gt $this.itemIndex[0])) {
            $this.rtsFormInputArray[1].processAtPoint_4($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point)
        }
    }
    [void] processGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $this.logUtil.putF_3(((([CommonLabels]::getInstance_0().INDEX_LABEL + [JR]::str($index)) + ' > ') + [JR]::str($this.itemIndex[0])), $this, $commonStrings.PROCESS)
        if (($this.isStickyItemSelected_0() -and ([JR]::eq($associatedRtsLayer, [CollidableDestroyableDamageableLayer]::getNullInstance_0())))) {
            if (($this.getSelectedStickyItemIndex_0() -le $this.itemIndex[0])) {
                $this.rtsFormInputArray[0].processGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index)
            }
        } elseif (($index -gt $this.itemIndex[0])) {
            $this.rtsFormInputArray[1].processGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index)
        }
    }
    [object] processSticky_4($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point) {
        return $this.rtsFormInputArray[0].processSticky_4($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point)
        return $null
    }
    [void] processStickyGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index) {
        $this.rtsFormInputArray[0].processStickyGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index)
    }
    [object] getSelectedStickyItemIndex_0() {
        return $this.rtsFormInputArray[0].getSelectedStickyItemIndex_0()
        return $null
    }
    [object] isStickyItemSelected_0() {
        return $this.rtsFormInputArray[0].isStickyItemSelected_0()
        return $null
    }
    [void] setStickyItemSelected_1($stickyItemSelected_l) {
        $this.rtsFormInputArray[0].setStickyItemSelected_1($stickyItemSelected_l)
    }
    [object] getSelectedStickyItem_0() {
        return $this.rtsFormInputArray[0].getSelectedStickyItem_0()
        return $null
    }
    [void] setSelectedStickyItem_1($selectedStickyItem_l) {
        $this.rtsFormInputArray[0].setSelectedStickyItem_1($selectedStickyItem_l)
    }
}


