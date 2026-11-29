# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

class PathFinder : GeographicPathFinderBase {
    [object] $logUtil = $null
    [object] $basicArrayListUtil = $null
    [object] $mathUtil = $null
    [object] $openPriorityQueue = $null
    [object] $closedSet = $null
    [object] $geographicMapInterface = $null
    [object] $costArray = $null

    [void] initFields_PathFinder() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicArrayListUtil = [BasicArrayListUtil]::getInstance_0()
        $this.mathUtil = [MathUtil]::getInstance_0()
        $this.openPriorityQueue = [ABPriorityQueue]::new().jinit_ABPriorityQueue_0()
        $this.closedSet = [ABHashSet]::new().jinit_ABHashSet_0()
        $this.geographicMapInterface = [NullUtil]::getInstance_0().NULL_OBJECT
        $this.costArray = [PathFindingNodeCost]::NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY
    }

    [object] jinit_PathFinder_0() {
        $this.jinit_GeographicPathFinderBase_0()
        $this.initFields_PathFinder()
        return $this
    }
    [void] init_1($geographicMapInterface_l) {
        $this.geographicMapInterface = $geographicMapInterface_l
        $tiledLayer = $geographicMapInterface_l.getAllBinaryTiledLayer_0()
        $this.costArray = [JR]::newArray2('object', $tiledLayer.getColumns_0(), $tiledLayer.getRows_0())
        $basicGeographicMapCellPositionFactory = $geographicMapInterface_l.getGeographicMapCellPositionFactory_0()
        $node = $null
        $sizeX = $this.costArray.Length
        $sizeY = $this.costArray[0].Length
        $column = 0
        for (; ($column -lt $sizeX); $column++) {
            $row = 0
            for (; ($row -lt $sizeY); $row++) {
                $geographicMapCellType = $geographicMapInterface_l.getCellTypeAt_1($basicGeographicMapCellPositionFactory.getAt_2($column, $row))
                $raceTrackGeographicMapCellType = $geographicMapCellType
                $node = [PathFindingNodeCost]::new().jinit_PathFindingNodeCost_3([NullUtil]::getInstance_0().NULL_OBJECT, $basicGeographicMapCellPositionFactory.getAt_2($column, $row), [PathFindingNodeCostInfo]::new().jinit_PathFindingNodeCostInfo_2([long]($raceTrackGeographicMapCellType.getTravelCost_0()), [long]([JR]::i32(-1))))
                $this.costArray[$column][$row] = $node
            }
        }
    }
    [object] searchTotalPath_3($startPathFindingNodeList, $endPathFindingNodeList, $totalPaths) {
        try {
            return $this.search_2($startPathFindingNodeList.get_1(0), $endPathFindingNodeList.get_1(0))
        } catch {
            $jcaughtN72369 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72369, [Exception])) {
                $e = $jcaughtN72369
            $commonStrings_l = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings_l.EXCEPTION, $this, 'search', $e)
            return $this.basicArrayListUtil.getImmutableInstance_0()
            } else {
                throw $jcaughtN72369
            }
        }
        return $null
    }
    [object] searchTotalPathN_4($startPathFindingNodeList, $endPathFindingNodeList, $totalPaths, $multipassState) {
        if (($multipassState.step -eq 0)) {
            $multipassState.step++
        } elseif (($multipassState.step -eq 1)) {
            $this.searchStart_3($startPathFindingNodeList.get_1(0), $endPathFindingNodeList.get_1(0), $multipassState)
        } elseif (($multipassState.step -eq 2)) {
            return $this.searchN_3($startPathFindingNodeList.get_1(0), $endPathFindingNodeList.get_1(0), $multipassState)
        }
        return $this.basicArrayListUtil.getImmutableInstance_0()
        return $null
    }
    [object] search_2($startPathFindingNode, $endPathFindingNode) {
        $list = $this.findPath_2($startPathFindingNode.geographicMapCellPosition, $endPathFindingNode.geographicMapCellPosition)
        $pathList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $pathList.add_1($list)
        return $pathList
        return $null
    }
    [void] searchStart_3($startPathFindingNode, $endPathFindingNode, $multipassState) {
        $this.findPathStart_3($startPathFindingNode.geographicMapCellPosition, $endPathFindingNode.geographicMapCellPosition, $multipassState)
    }
    [object] searchN_3($startPathFindingNode, $endPathFindingNode, $multipassState) {
        $list = $this.findPathEnd_3($startPathFindingNode.geographicMapCellPosition, $endPathFindingNode.geographicMapCellPosition, $multipassState)
        if (([JR]::isNull($list))) {
            return $this.basicArrayListUtil.getImmutableInstance_0()
        }
        $pathList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $pathList.add_1($list)
        $multipassState.iteration = 0
        $multipassState.step = 0
        return $pathList
        return $null
    }
    [object] findPath_2($start, $target) {
        $this.openPriorityQueue.clear_0()
        $this.closedSet.clear_0()
        $discoveryCalculation = 0L
        $node = $null
        $targetColumn = $target.getColumn_0()
        $targetRow = $target.getRow_0()
        $sizeX = $this.costArray.Length
        $sizeY = $this.costArray[0].Length
        $column = 0
        for (; ($column -lt $sizeX); $column++) {
            $row = 0
            for (; ($row -lt $sizeY); $row++) {
                $discoveryCalculation = [JR]::i64([long]($this.mathUtil.abs_1([JR]::i32($column - $targetColumn))) + [long]($this.mathUtil.abs_1([JR]::i32($row - $targetRow))))
                $node = $this.costArray[$column][$row]
                $node.pathFindingNodeCostInfoP.totalCostP = 0L
                $node.pathFindingNodeCostInfoP.costToEndP = $discoveryCalculation
            }
        }
        $startNode = $this.costArray[$start.getColumn_0()][$start.getRow_0()]
        $this.openPriorityQueue.add_1($startNode)
        $geographicMapInterface_l = $this.geographicMapInterface
        $basicGeographicMapCellPositionFactory = $geographicMapInterface_l.getGeographicMapCellPositionFactory_0()
        $allBinaryTiledLayer = $geographicMapInterface_l.getAllBinaryTiledLayer_0()
        $targetNode = $this.costArray[$target.getColumn_0()][$target.getRow_0()]
        $current = $null
        do {
            $current = $this.openPriorityQueue.poll_0()
            $this.closedSet.add_1($current)
            if ($current.equals_1($targetNode)) {
                return $this.extractPath_2($start, $current)
            }
            $neighbor = $null
            $neighborInfo = $null
            $calculatedCost = 0L
            $column = [JR]::i32($current.geographicMapCellPosition.getColumn_0() - 1)
            for (; ($column -lt [JR]::i32($current.geographicMapCellPosition.getColumn_0() + 2)); $column++) {
                $row = [JR]::i32($current.geographicMapCellPosition.getRow_0() - 1)
                for (; ($row -lt [JR]::i32($current.geographicMapCellPosition.getRow_0() + 2)); $row++) {
                    if (((((($column -gt 0) -and ($row -gt 0)) -and ($column -lt $allBinaryTiledLayer.getColumns_0())) -and ($row -lt $allBinaryTiledLayer.getRows_0())) -and $geographicMapInterface_l.isOnMap_1($basicGeographicMapCellPositionFactory.getAt_2($column, $row)))) {
                        $neighbor = $this.costArray[$column][$row]
                        if ($this.closedSet.contains_1($neighbor)) {
                            continue
                        }
                        $neighborInfo = $neighbor.pathFindingNodeCostInfoP
                        $calculatedCost = [JR]::i64([JR]::i64($neighborInfo.costToEndP + $neighborInfo.costFromStartP) + $current.pathFindingNodeCostInfoP.totalCostP)
                        if ((($calculatedCost -lt $neighborInfo.totalCostP) -or (-not $this.openPriorityQueue.contains_1($neighbor)))) {
                            $neighborInfo.totalCostP = $calculatedCost
                            $neighbor.parent = $current
                            if ((-not $this.openPriorityQueue.contains_1($neighbor))) {
                                if ($geographicMapInterface_l.isOfFourDirections_2($current.geographicMapCellPosition, $neighbor.geographicMapCellPosition)) {
                                    $this.openPriorityQueue.add_1($neighbor)
                                }
                            }
                        }
                    }
                }
            }
        } while ((-not $this.openPriorityQueue.isEmpty_0()))
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] findPathStart_3($start, $target, $multipassState) {
        $this.openPriorityQueue.clear_0()
        $this.closedSet.clear_0()
        $discoveryCalculation = 0L
        $node = $null
        $targetColumn = $target.getColumn_0()
        $targetRow = $target.getRow_0()
        $sizeX = $this.costArray.Length
        $sizeY = $this.costArray[0].Length
        $column = 0
        for (; ($column -lt $sizeX); $column++) {
            $row = 0
            for (; ($row -lt $sizeY); $row++) {
                $discoveryCalculation = [JR]::i64([long]($this.mathUtil.abs_1([JR]::i32($column - $targetColumn))) + [long]($this.mathUtil.abs_1([JR]::i32($row - $targetRow))))
                $node = $this.costArray[$column][$row]
                $node.pathFindingNodeCostInfoP.totalCostP = 0L
                $node.pathFindingNodeCostInfoP.costToEndP = $discoveryCalculation
            }
        }
        $startNode = $this.costArray[$start.getColumn_0()][$start.getRow_0()]
        $this.openPriorityQueue.add_1($startNode)
        $multipassState.step++
    }
    [object] findPathEnd_3($start, $target, $multipassState) {
        $geographicMapInterface_l = $this.geographicMapInterface
        $basicGeographicMapCellPositionFactory = $geographicMapInterface_l.getGeographicMapCellPositionFactory_0()
        $allBinaryTiledLayer = $geographicMapInterface_l.getAllBinaryTiledLayer_0()
        $targetNode = $this.costArray[$target.getColumn_0()][$target.getRow_0()]
        $current = $null
        $total = 0
        do {
            $current = $this.openPriorityQueue.poll_0()
            $this.closedSet.add_1($current)
            if ($current.equals_1($targetNode)) {
                return $this.extractPath_2($start, $current)
            }
            $neighbor = $null
            $neighborInfo = $null
            $calculatedCost = 0L
            $column = [JR]::i32($current.geographicMapCellPosition.getColumn_0() - 1)
            for (; ($column -lt [JR]::i32($current.geographicMapCellPosition.getColumn_0() + 2)); $column++) {
                $row = [JR]::i32($current.geographicMapCellPosition.getRow_0() - 1)
                for (; ($row -lt [JR]::i32($current.geographicMapCellPosition.getRow_0() + 2)); $row++) {
                    if (((((($column -gt 0) -and ($row -gt 0)) -and ($column -lt $allBinaryTiledLayer.getColumns_0())) -and ($row -lt $allBinaryTiledLayer.getRows_0())) -and $geographicMapInterface_l.isOnMap_1($basicGeographicMapCellPositionFactory.getAt_2($column, $row)))) {
                        $neighbor = $this.costArray[$column][$row]
                        if ($this.closedSet.contains_1($neighbor)) {
                            continue
                        }
                        $neighborInfo = $neighbor.pathFindingNodeCostInfoP
                        $calculatedCost = [JR]::i64([JR]::i64($neighborInfo.costToEndP + $neighborInfo.costFromStartP) + $current.pathFindingNodeCostInfoP.totalCostP)
                        if ((($calculatedCost -lt $neighborInfo.totalCostP) -or (-not $this.openPriorityQueue.contains_1($neighbor)))) {
                            $neighborInfo.totalCostP = $calculatedCost
                            $neighbor.parent = $current
                            if ((-not $this.openPriorityQueue.contains_1($neighbor))) {
                                if ($geographicMapInterface_l.isOfFourDirections_2($current.geographicMapCellPosition, $neighbor.geographicMapCellPosition)) {
                                    $this.openPriorityQueue.add_1($neighbor)
                                }
                            }
                        }
                    }
                }
            }
            $total++
            if (($total -gt 10)) {
                return $this.basicArrayListUtil.getImmutableInstance_0()
            }
        } while ((-not $this.openPriorityQueue.isEmpty_0()))
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] extractPath_2($start, $current) {
        $path = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        while ((-not [JR]::eq($current.parent, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            $path.add_1($current.geographicMapCellPosition)
            $current = $current.parent
        }
        $path.add_1($start)
        $this.basicArrayListUtil.reverse_1($path)
        return $path
        return $null
    }
}


