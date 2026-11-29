# Generated Code Do Not Modify
# package org.allbinary.game.layer

class GeographicMapCellPositionArea : GeographicMapCellPositionAreaBase {
    [object] $cellPositionsUtil = $null
    [object] $layerCoveringCellPositionsUtil = $null
    [object] $reusableOccupyingGeographicMapCellPositionList = $null
    [object] $reusableSurroundingGeographicMapCellPositionList = $null
    [object] $surroundingCircularIndexUtil = $null
    [object] $layerInterface = $null
    [object] $LIST = $null
    [object] $occupyingGeographicMapCellPositionList = $null
    [object] $surroundingGeographicMapCellPositionList = $null

    [void] initFields_GeographicMapCellPositionArea() {
        $this.cellPositionsUtil = [CellPositionsUtil]::getInstance_0()
        $this.layerCoveringCellPositionsUtil = [LayerCoveringCellPositionsUtil]::getInstance_0()
        $this.reusableOccupyingGeographicMapCellPositionList = [BasicArrayListS]::new().jinit_BasicArrayListS_1(4)
        $this.reusableSurroundingGeographicMapCellPositionList = [BasicArrayListS]::new().jinit_BasicArrayListS_1(12)
        $this.surroundingCircularIndexUtil = [CircularIndexUtil]::createInstance_1(0)
        $this.LIST = [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
        $this.occupyingGeographicMapCellPositionList = $this.LIST
        $this.surroundingGeographicMapCellPositionList = $this.LIST
    }
    [object] jinit_GeographicMapCellPositionArea_1($layerInterface_l) {
        $this.jinit_GeographicMapCellPositionAreaBase_0()
        $this.initFields_GeographicMapCellPositionArea()
        $this.layerInterface = $layerInterface_l
        return $this
    }
    [void] update_1($geographicMapInterface) {
        $this.occupyingGeographicMapCellPositionList = $this.layerCoveringCellPositionsUtil.getAllXY_5($geographicMapInterface, $this.layerInterface, $this.layerInterface.getXP_0(), $this.layerInterface.getYP_0(), $this.reusableOccupyingGeographicMapCellPositionList)
        $this.surroundingGeographicMapCellPositionList = $this.cellPositionsUtil.getAllSurrounding_3($geographicMapInterface, $this.occupyingGeographicMapCellPositionList, $this.reusableSurroundingGeographicMapCellPositionList)
        $this.surroundingCircularIndexUtil.setSize_1($this.surroundingGeographicMapCellPositionList.size_0())
    }
    [object] getOccupyingGeographicMapCellPositionList_0() {
        return $this.occupyingGeographicMapCellPositionList
        return $null
    }
    [object] getSurroundingGeographicMapCellPositionList_0() {
        return $this.surroundingGeographicMapCellPositionList
        return $null
    }
    [object] getNextSurroundingGeographicMapCellPosition_0() {
        $geographicMapCellPosition = $this.surroundingGeographicMapCellPositionList.get_1($this.surroundingCircularIndexUtil.getIndex_0())
        $this.surroundingCircularIndexUtil.next_0()
        return $geographicMapCellPosition
        return $null
    }
}


