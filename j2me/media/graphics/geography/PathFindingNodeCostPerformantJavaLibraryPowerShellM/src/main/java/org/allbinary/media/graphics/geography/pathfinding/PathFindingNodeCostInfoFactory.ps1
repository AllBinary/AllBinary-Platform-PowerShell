# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

class PathFindingNodeCostInfoFactory : PathFindingNodeCostInfoFactoryBase {

    [void] initFields_PathFindingNodeCostInfoFactory() {
    }
    [object] jinit_PathFindingNodeCostInfoFactory_1($max) {
        $this.jinit_PathFindingNodeCostInfoFactoryBase_0()
        $this.initFields_PathFindingNodeCostInfoFactory()
        return $this
    }
    [void] create_5($geographicMapInterface, $goingToGeographicMapCellPosition, $geographicMapCellPosition, $costFromStart, $costToEnd) {
    }
    [object] getTotalCost_3($geographicMapInterface, $comingFromGeographicMapCellPosition, $geographicMapCellPosition) {
        $geographicMapCellType = $geographicMapInterface.getCellTypeAt_1($comingFromGeographicMapCellPosition)
        $geographicMapCellType2 = $geographicMapInterface.getCellTypeAt_1($geographicMapCellPosition)
        $raceTrackGeographicMapCellType = $geographicMapCellType
        $raceTrackGeographicMapCellType2 = $geographicMapCellType2
        return [JR]::i64([long]($raceTrackGeographicMapCellType.getTravelCost_0()) + [long]($raceTrackGeographicMapCellType2.getTravelCost_0()))
        return $null
    }
}


