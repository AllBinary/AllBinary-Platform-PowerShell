# Generated Code Do Not Modify
# package org.allbinary.game.input.form

class RTSFormInput : JObject {
    [object] $logUtil = $null
    [object] $groupCommonFactory = $null
    [object] $hashtable = $null
    [object] $newUnconstructedRTSLayerInterfaceArray = $null
    [object] $groupInterfaceArray = $null
    [object] $selectedGeographicCellPosition = $null
    [object] $stickyItemSelected = $false
    [object] $selectedStickyItemIndex = 0
    [object] $selectedStickyItem = $null

    [void] initFields_RTSFormInput() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.groupCommonFactory = [GroupCommonFactory]::getInstance_0()
        $this.hashtable = [StdUtil]::getInstance_0().createHashtable_0()
        $this.newUnconstructedRTSLayerInterfaceArray = [object[]]::new(7)
        $this.selectedGeographicCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        $this.selectedStickyItem = [ABCustomItem]::getNullInstance_0()
    }
    [object] jinit_RTSFormInput_1($groupInterfaceArray_l) {
        $this.jinit_JObject_0()
        $this.initFields_RTSFormInput()
        $size = $this.newUnconstructedRTSLayerInterfaceArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.newUnconstructedRTSLayerInterfaceArray[$index] = [CollidableDestroyableDamageableLayer]::getNullInstance_0()
        }
        $this.groupInterfaceArray = $groupInterfaceArray_l
        $this.hashtable.put_2([DirectionFactory]::getInstance_0().NAME, [DirectionFactory]::getInstance_0().DOWN)
        if ((-not [JR]::isNull($groupInterfaceArray_l))) {
            $this.hashtable.put_2($this.groupCommonFactory.ID, $groupInterfaceArray_l)
        }
        return $this
    }
    [void] setAllBinaryGameLayerManager_1($allBinaryGameLayerManager) {
    }
    [void] processAtPoint_4($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point) {
        $index = $this.getIndexAt_2($rtsPlayerLayerInterface, $point)
        if (($index -lt 0)) {
            return
        }
        $scrollSelectionForm = $rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0()
        $item = $scrollSelectionForm.get_1($index)
        if (([JR]::isNull($item))) {
            return
        }
        $this.processGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index)
    }
    [void] process_1($layerManager) {
        $this.setAllBinaryGameLayerManager_1($layerManager)
    }
    [void] processGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index) {
    }
    [object] processSticky_4($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point) {
        $index = $this.getIndexAt_2($rtsPlayerLayerInterface, $point)
        if (($index -lt 0)) {
            return $false
        }
        $scrollSelectionForm = $rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0()
        $item = $scrollSelectionForm.get_1($index)
        if (([JR]::isNull($item))) {
            return $false
        }
        $this.processStickyGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index)
        return $true
        return $null
    }
    [void] processStickyGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index) {
    }
    [object] getItemAt_2($rtsPlayerLayerInterface, $point) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Point: ').append_1([StringUtil]::getInstance_0().toString_1($point)).toString_0(), $this, 'getItemAt')
        $scrollSelectionForm = $rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0()
        return $scrollSelectionForm.getSelectedItem_1($point)
        return $null
    }
    [object] getIndexAt_2($rtsPlayerLayerInterface, $point) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Point: ').append_1([StringUtil]::getInstance_0().toString_1($point)).toString_0(), $this, 'getItemAt')
        $scrollSelectionForm = $rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0()
        return $scrollSelectionForm.getSelectedIndexForPoint_1($point)
        return $null
    }
    [object] getInstance_3($layerManager, $aItem, $geographicMapCellPosition) {
        $item = $aItem
        $layerInterfaceFactoryInterface = $item.getLayerInterfaceFactoryInterface_0()
        $cellPoint = $geographicMapCellPosition.getPoint_0()
        if ((-not [JR]::isNull($layerInterfaceFactoryInterface))) {
            $this.hashtable.put_2([AllBinaryGameLayerManager]::ID, $layerManager)
            return $layerInterfaceFactoryInterface.getNextInstance_4($this.getHashtable_0(), $cellPoint.getX_0(), $cellPoint.getY_0(), $cellPoint.getZ_0())
        }
        return [CollidableDestroyableDamageableLayer]::getNullInstance_0()
        return $null
    }
    [object] getSelectedGeographicCellPosition_0() {
        return $this.selectedGeographicCellPosition
        return $null
    }
    [void] setSelectedGeographicCellPosition_1($selectedGeographicCellPosition_l) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Selected GeographicMapCellPosition: ').append_1($selectedGeographicCellPosition_l.toString_0()).toString_0(), $this, 'setSelectedGeographicCellPosition')
        $this.selectedGeographicCellPosition = $selectedGeographicCellPosition_l
    }
    [object] isStickyItemSelected_0() {
        return $this.stickyItemSelected
        return $null
    }
    [void] setStickyItemSelected_1($stickyItemSelected_l) {
        $this.stickyItemSelected = $stickyItemSelected_l
    }
    [object] getSelectedStickyItem_0() {
        return $this.selectedStickyItem
        return $null
    }
    [void] setSelectedStickyItem_1($selectedStickyItem_l) {
        $this.selectedStickyItem = $selectedStickyItem_l
    }
    [object] getSelectedStickyItemIndex_0() {
        return $this.selectedStickyItemIndex
        return $null
    }
    [void] setSelectedStickyItemIndex_1($selectedStickyItemIndex_l) {
        $this.selectedStickyItemIndex = $selectedStickyItemIndex_l
    }
    [object] getHashtable_0() {
        return $this.hashtable
        return $null
    }
}


