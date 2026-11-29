# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack

class PathFinderGraphHackVisitor : BasePathFinderGraphVisitor {
    [object] $logUtil = $null

    [void] initFields_PathFinderGraphHackVisitor() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PathFinderGraphHackVisitor_4($geographicMapInterface_l, $edgeMinimum_l, $minPathWeight_l, $maxPathWeight_l) {
        $this.jinit_BasePathFinderGraphVisitor_4($geographicMapInterface_l, $edgeMinimum_l, $minPathWeight_l, $maxPathWeight_l)
        $this.initFields_PathFinderGraphHackVisitor()
        return $this
    }
    [void] visit_3($graph, $startPathFindingNodeList, $endPathFindingNodeList) {
        $this.fixStart_2($graph, $startPathFindingNodeList)
        $this.fixEnd_2($graph, $endPathFindingNodeList)
        $this.fixOverPassEdges_1($graph)
    }
    [void] fixStart_2($graph, $startPathFindingNodeList) {
        $geographicMapCellPositionFactory = $this.geographicMapInterface.getGeographicMapCellPositionFactory_0()
        $tiledLayer = $this.geographicMapInterface.getAllBinaryTiledLayer_0()
        $index = [JR]::i32($startPathFindingNodeList.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $startPathFindingNode = $startPathFindingNodeList.get_1($index)
            $geographicMapCellPosition = $startPathFindingNode.geographicMapCellPosition
            $column = $geographicMapCellPosition.getColumn_0()
            $row = $geographicMapCellPosition.getRow_0()
            $nextRow = [JR]::i32($row + 1)
            if ($tiledLayer.isOnTileLayer_2($column, $nextRow)) {
                $geographicMapCellPositionNeighbor = $geographicMapCellPositionFactory.getAt_2($column, $nextRow)
                $graph.removeEdge_2($geographicMapCellPosition, $geographicMapCellPositionNeighbor)
            }
        }
    }
    [void] fixEnd_2($graph, $endPathFindingNodeList) {
        $geographicMapCellPositionFactory = $this.geographicMapInterface.getGeographicMapCellPositionFactory_0()
        $tiledLayer = $this.geographicMapInterface.getAllBinaryTiledLayer_0()
        $index = [JR]::i32($endPathFindingNodeList.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $endPathFindingNode = $endPathFindingNodeList.get_1($index)
            $geographicMapCellPosition = $endPathFindingNode.geographicMapCellPosition
            $graph.addVertex_1($geographicMapCellPosition)
            $column = $geographicMapCellPosition.getColumn_0()
            $row = $geographicMapCellPosition.getRow_0()
            $nextRow = [JR]::i32($row + 1)
            if ($tiledLayer.isOnTileLayer_2($column, $nextRow)) {
                $geographicMapCellPositionNeighbor = $geographicMapCellPositionFactory.getAt_2($column, $nextRow)
                $graph.addEdge_2($geographicMapCellPosition, $geographicMapCellPositionNeighbor)
            }
        }
    }
    [void] fixOverPassEdges_1($graph) {
        $geographicMapCellPositionFactory = $this.geographicMapInterface.getGeographicMapCellPositionFactory_0()
        $raceTrackGeographicMap = $this.geographicMapInterface
        $CellPositionArray = $raceTrackGeographicMap.getRaceTrackData_0().getOverPassGeographicMapCellPositionArray_0()
        $index = [JR]::i32($CellPositionArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            $overPassGeographicMapCellPosition = $CellPositionArray[$index]
            $this.logUtil.putF_3(((('Fixing Over Pass: ' + [JR]::str($overPassGeographicMapCellPosition.getColumn_0())) + ', ') + [JR]::str($overPassGeographicMapCellPosition.getRow_0())), $this, 'fixOverPassEdges')
            $underPassGeographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2($overPassGeographicMapCellPosition.getColumn_0(), $overPassGeographicMapCellPosition.getRow_0())
            $rightUnderPassGeographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2([JR]::i32($overPassGeographicMapCellPosition.getColumn_0() + 1), $overPassGeographicMapCellPosition.getRow_0())
            $leftUnderPassGeographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2([JR]::i32($overPassGeographicMapCellPosition.getColumn_0() - 1), $overPassGeographicMapCellPosition.getRow_0())
            $graph.removeEdge_2($underPassGeographicMapCellPosition, $rightUnderPassGeographicMapCellPosition)
            $graph.removeEdge_2($underPassGeographicMapCellPosition, $leftUnderPassGeographicMapCellPosition)
            $graph.addVertex_1($overPassGeographicMapCellPosition)
            $graph.addEdge_2($overPassGeographicMapCellPosition, $rightUnderPassGeographicMapCellPosition)
            $graph.addEdge_2($overPassGeographicMapCellPosition, $leftUnderPassGeographicMapCellPosition)
        }
    }
    [void] fixPath_3($startPathFindingNodeList, $endPathFindingNodeList, $pathList) {
        $index = [JR]::i32($startPathFindingNodeList.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $endPathFindingNode = $endPathFindingNodeList.get_1($index)
            $startPathFindingNode = $startPathFindingNodeList.get_1($index)
            if ([BasicGeographicMapUtil]::getInstance_0().isSameCellPosition_2($startPathFindingNode.geographicMapCellPosition, $endPathFindingNode.geographicMapCellPosition)) {
                if ($pathList.remove_1($endPathFindingNode.geographicMapCellPosition)) {
                    $pathList.remove_1($startPathFindingNode.geographicMapCellPosition)
                    $pathList.addAt_2(0, $startPathFindingNode.geographicMapCellPosition)
                }
            }
        }
        $this.removeOverPassEdges_1($pathList)
    }
    [void] removeOverPassEdges_1($pathList) {
        $geographicMapCellPositionFactory = $this.geographicMapInterface.getGeographicMapCellPositionFactory_0()
        $raceTrackGeographicMap = $this.geographicMapInterface
        $CellPositionArray = $raceTrackGeographicMap.getRaceTrackData_0().getOverPassGeographicMapCellPositionArray_0()
        $index = [JR]::i32($CellPositionArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            $overPassGeographicMapCellPosition = $CellPositionArray[$index]
            $underPassGeographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2($overPassGeographicMapCellPosition.getColumn_0(), $overPassGeographicMapCellPosition.getRow_0())
            $indexOf = $pathList.indexOf_1($overPassGeographicMapCellPosition)
            if (($indexOf -ne [JR]::i32(-1))) {
                $pathList.set_2($indexOf, $underPassGeographicMapCellPosition)
            }
        }
    }
    [object] isValid_1($graphPath) {
        if (((($graphPath.getEdgeList_0().size_0() -gt $this.edgeMinimum) -and ($graphPath.getWeight_0() -lt $this.maxPathWeight)) -and ($graphPath.getWeight_0() -gt $this.minPathWeight))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
}


