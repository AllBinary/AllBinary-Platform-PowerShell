# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

class PathFindingNodeCostInfoFactory : PathFindingNodeCostInfoFactoryBase {
    [object] $pathFindingNodeCostInfoAdjacencyList = $null

    [void] initFields_PathFindingNodeCostInfoFactory() {
    }
    [object] jinit_PathFindingNodeCostInfoFactory_1($max) {
        $this.jinit_PathFindingNodeCostInfoFactoryBase_0()
        $this.initFields_PathFindingNodeCostInfoFactory()
        $this.pathFindingNodeCostInfoAdjacencyList = [JR]::newArray2('object', $max, $max)
        return $this
    }
    [void] create_5($geographicMapInterface, $goingToGeographicMapCellPosition, $geographicMapCellPosition, $costFromStart, $costToEnd) {
        $this.getInstance_4($goingToGeographicMapCellPosition, $geographicMapCellPosition, $costFromStart, $costToEnd)
    }
    [object] getInstance_4($goingToGeographicMapCellPosition, $geographicMapCellPosition, $costFromStart, $costToEnd) {
        $pathFindingNodeCostInfo = $this.getInstance_2($goingToGeographicMapCellPosition, $geographicMapCellPosition)
        if (([JR]::isNull($pathFindingNodeCostInfo))) {
            $pathFindingNodeCostInfo = [PathFindingNodeCostInfo]::new().jinit_PathFindingNodeCostInfo_2($costFromStart, $costToEnd)
            $pathFindingNodeCostInfo.setCalculatedTotalCost_0()
            $this.pathFindingNodeCostInfoAdjacencyList[$geographicMapCellPosition.getId_0()][$goingToGeographicMapCellPosition.getId_0()] = $pathFindingNodeCostInfo
        } else {
            $pathFindingNodeCostInfo.setCostFromStart_1($costFromStart)
            $pathFindingNodeCostInfo.setCostToEnd_1($costToEnd)
            $pathFindingNodeCostInfo.setCalculatedTotalCost_0()
        }
        return $pathFindingNodeCostInfo
        return $null
    }
    [object] getInstance_2($goingToFromGeographicMapCellPosition, $geographicMapCellPosition) {
        return $this.pathFindingNodeCostInfoAdjacencyList[$geographicMapCellPosition.getId_0()][$goingToFromGeographicMapCellPosition.getId_0()]
        return $null
    }
    [object] getTotalCost_3($geographicMapInterface, $comingFromGeographicMapCellPosition, $geographicMapCellPosition) {
        return $this.getInstance_2($comingFromGeographicMapCellPosition, $geographicMapCellPosition).totalCostP
        return $null
    }
}


