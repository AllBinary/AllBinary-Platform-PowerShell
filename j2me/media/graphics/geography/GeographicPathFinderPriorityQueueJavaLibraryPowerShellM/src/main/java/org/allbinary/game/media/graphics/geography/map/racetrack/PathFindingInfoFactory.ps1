# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack

class PathFindingInfoFactory : BasePathFindingInfoFactory {
    [object] $pathFindingInfo = $null
    [object] $pathFinder = $null
    static [object] $instance = $null
    static [object] $MAX = 32768

    static PathFindingInfoFactory() {
        [PathFindingInfoFactory]::instance = [PathFindingInfoFactory]::new().jinit_PathFindingInfoFactory_0()
    }

    [void] initFields_PathFindingInfoFactory() {
    }
    static [object] getInstance_0() {
        return [PathFindingInfoFactory]::instance
        return $null
    }
    static [void] initMax_1($max_l) {
        [PathFindingInfoFactory]::MAX = $max_l
    }
    [object] jinit_PathFindingInfoFactory_0() {
        $this.jinit_BasePathFindingInfoFactory_0()
        $this.initFields_PathFindingInfoFactory()
        $this.pathFindingInfo = [PathFindingInfo]::new().jinit_PathFindingInfo_3([PathFindingNodeCostInfoFactory]::new().jinit_PathFindingNodeCostInfoFactory_1([PathFindingInfoFactory]::MAX), [BasicArrayListS]::new().jinit_BasicArrayListS_1(1), [BasicArrayListS]::new().jinit_BasicArrayListS_1(1))
        $this.pathFinder = [PathFinder]::new().jinit_PathFinder_0()
        return $this
    }
    [object] getInstancePathFindingInfo_2($geographicMapInterface, $mapArray) {
        $pathFindingInfo_l = [PathFindingInfo]::new().jinit_PathFindingInfo_3($this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface_0(), [BasicArrayListS]::new().jinit_BasicArrayListS_1(1), [BasicArrayListS]::new().jinit_BasicArrayListS_1(1))
        [RaceTrackRoadsGeographicMapCellHistoryFactory]::getInstance_0().init_0()
        $this.init_3($geographicMapInterface, $pathFindingInfo_l, $mapArray)
        $this.pathFinder.init_1($geographicMapInterface)
        $pathFindingInfo_l.setPathFinder_1($this.pathFinder)
        return $pathFindingInfo_l
        return $null
    }
    [void] init_3($geographicMapInterface, $pathFindingInfo_l, $mapArray) {
        ([BasePathFindingInfoFactory]$this).init_3($geographicMapInterface, $pathFindingInfo_l, $mapArray)
        $this.buildPathFindingNodes_3($geographicMapInterface, $pathFindingInfo_l, $mapArray)
    }
    [void] buildPathFindingNodesForCellPosition_4($geographicMapInterface, $pathFindingInfo_l, $mapArray, $cellPosition) {
    }
    [void] buildPathFindingNodes_3($geographicMapInterface, $pathFindingInfo_l, $mapArray) {
        $geographicMapCellPositionFactory = $geographicMapInterface.getGeographicMapCellPositionFactory_0()
        $allBinaryTiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0()
        $totalColumns = $allBinaryTiledLayer.getColumns_0()
        $totalRows = $allBinaryTiledLayer.getRows_0()
        $column = 0
        for (; ($column -lt $totalColumns); $column++) {
            $row = 0
            for (; ($row -lt $totalRows); $row++) {
                $this.buildPathFindingNodesForCellPosition_4($geographicMapInterface, $pathFindingInfo_l, $mapArray, $geographicMapCellPositionFactory.getAt_2($column, $row))
            }
        }
    }
}


