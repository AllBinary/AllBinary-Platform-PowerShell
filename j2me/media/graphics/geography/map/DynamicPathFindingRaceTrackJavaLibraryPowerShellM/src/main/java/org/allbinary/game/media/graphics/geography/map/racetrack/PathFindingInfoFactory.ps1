# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack

class PathFindingInfoFactory : BasePathFindingInfoFactory {
    [object] $MAX_DIRECTIONS = 0
    [object] $pathFindingInfo = $null
    [object] $basicGeographicMapGraph = $null
    [object] $basicGeographicMapPathFinder = $null
    [object] $pathFinderGraphVisitorFactoryInterface = $null
    static [object] $instance = $null

    [void] initFields_PathFindingInfoFactory() {
        $this.MAX_DIRECTIONS = 4
    }
    static [object] getInstance_0() {
        return [PathFindingInfoFactory]::instance
        return $null
    }
    static [void] initMax_1($max) {
        [PathFindingInfoFactory]::instance = [PathFindingInfoFactory]::new().jinit_PathFindingInfoFactory_2([SimplePathFinderGraphVisitorFactory]::new().jinit_SimplePathFinderGraphVisitorFactory_3(1, 1, [JInteger]::MAX_VALUE), $max)
    }
    [object] jinit_PathFindingInfoFactory_2($pathFinderGraphVisitorFactoryInterface_l, $max) {
        $this.jinit_BasePathFindingInfoFactory_0()
        $this.initFields_PathFindingInfoFactory()
        $commonStrings = [CommonStrings]::getInstance_0()
        [PreLogUtil]::put_3('Using Dynamic Path Finding', $this, $commonStrings.GET_INSTANCE)
        $this.basicGeographicMapPathFinder = [BasicGeographicMapPathFinder]::new().jinit_BasicGeographicMapPathFinder_1($max)
        $this.pathFindingInfo = [PathFindingInfo]::new().jinit_PathFindingInfo_3([PathFindingNodeCostInfoFactory]::new().jinit_PathFindingNodeCostInfoFactory_1($max), [BasicArrayListS]::new().jinit_BasicArrayListS_1(1), [BasicArrayListS]::new().jinit_BasicArrayListS_1(1))
        $this.basicGeographicMapGraph = [BasicGeographicMapGraph]::new().jinit_BasicGeographicMapGraph_1($this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface_0())
        $this.pathFinderGraphVisitorFactoryInterface = $pathFinderGraphVisitorFactoryInterface_l
        return $this
    }
    [object] getInstancePathFindingInfo_2($geographicMapInterface, $mapArray) {
        $pathFindingInfo_l = [PathFindingInfo]::new().jinit_PathFindingInfo_3($this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface_0(), [BasicArrayListS]::new().jinit_BasicArrayListS_1(1), [BasicArrayListS]::new().jinit_BasicArrayListS_1(1))
        [RaceTrackRoadsGeographicMapCellHistoryFactory]::getInstance_0().init_0()
        $this.init_3($geographicMapInterface, $pathFindingInfo_l, $mapArray)
        $this.basicGeographicMapPathFinder.init_3($geographicMapInterface, $this.basicGeographicMapGraph, $this.pathFinderGraphVisitorFactoryInterface.getInstance_1($geographicMapInterface))
        $pathFindingInfo_l.setPathFinder_1($this.basicGeographicMapPathFinder)
        return $pathFindingInfo_l
        return $null
    }
    [void] init_3($geographicMapInterface, $pathFindingInfo_l, $mapArray) {
        ([BasePathFindingInfoFactory]$this).init_3($geographicMapInterface, $pathFindingInfo_l, $mapArray)
        $this.buildPathFindingNodes_3($geographicMapInterface, $pathFindingInfo_l, $mapArray)
    }
    [void] buildPathFindingNodesForCellPosition_4($geographicMapInterface, $pathFindingInfo_l, $mapArray, $cellPosition) {
        $geographicMapCellPositionFactory = $geographicMapInterface.getGeographicMapCellPositionFactory_0()
        $cellTypeId = $mapArray[$cellPosition.getRow_0()][$cellPosition.getColumn_0()]
        $geographicMapCellType = [GeographicMapCellTypeFactory]::getInstance_0().get_1($geographicMapInterface.getCellTypeFromMapCellTypeInt_1($cellTypeId))
        $raceTrackGeographicMapCellType = $geographicMapCellType
        $allBinaryTiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0()
        $pathFindingNodeCostInfoFactoryInterface = $pathFindingInfo_l.getPathFindingNodeCostInfoFactoryInterface_0()
        $basicGeographicMapUtil = [BasicGeographicMapUtil]::getInstance_0()
        $row = 0
        $column = 0
        $goingToGeographicMapCellPosition = $null
        $costFromStart = 0
        $costToEnd = 0
        $index = 0
        for (; ($index -lt $this.MAX_DIRECTIONS); $index++) {
            $row = $basicGeographicMapUtil.getBorderingRow_2($index, $cellPosition)
            $column = $basicGeographicMapUtil.getBorderingColumn_2($index, $cellPosition)
            if ((((($row -lt $allBinaryTiledLayer.getRows_0()) -and ($column -lt $allBinaryTiledLayer.getColumns_0())) -and ($row -ge 0)) -and ($column -ge 0))) {
                $goingToGeographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2($column, $row)
                $costFromStart = $raceTrackGeographicMapCellType.getTravelCost_0()
                $costToEnd = $costFromStart
                $pathFindingNodeCostInfoFactoryInterface.create_5($geographicMapInterface, $goingToGeographicMapCellPosition, $cellPosition, $costFromStart, $costToEnd)
            }
        }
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


