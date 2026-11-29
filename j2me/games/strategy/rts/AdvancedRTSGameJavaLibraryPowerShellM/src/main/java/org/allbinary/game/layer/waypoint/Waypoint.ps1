# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

class Waypoint : WaypointBase {
    static [string] $jinterfaces = ' BuildingEventListenerInterface '
    [object] $logUtil = $null
    [object] $basicArrayListUtil = $null
    [object] $ownerLayer = $null
    [object] $endList = $null
    [object] $paths = $null

    [void] initFields_Waypoint() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicArrayListUtil = [BasicArrayListUtil]::getInstance_0()
        $this.endList = $this.basicArrayListUtil.getImmutableInstance_0()
        $this.paths = $this.basicArrayListUtil.NULL_ARRAY_OF_ARRAY
    }
    [object] jinit_Waypoint_2($ownerLayer_l, $sound_l) {
        $this.jinit_WaypointBase_1($sound_l)
        $this.initFields_Waypoint()
        $this.ownerLayer = $ownerLayer_l
        return $this
    }
    [void] setAllBinaryGameLayerManager_1($allBinaryGameLayerManager) {
        ([WaypointBase]$this).setAllBinaryGameLayerManager_1($allBinaryGameLayerManager)
        $geographicMapCompositeInterface = $allBinaryGameLayerManager
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        $tiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0()
        if ((-not [JR]::eq($this.paths, $this.basicArrayListUtil.NULL_ARRAY_OF_ARRAY))) {
            throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        }
        $this.endList = $this.ownerLayer.getEndGeographicMapCellPositionList_0()
        $this.paths = [JR]::newArray2('object', $tiledLayer.getColumns_0(), $tiledLayer.getRows_0())
        $this.clearPaths_0()
    }
    [void] releaseCachedPaths_0() {
        $columnIndex = $this.paths.Length
        for (; ((--$columnIndex) -ge 0); ) {
            $rowIndex = $this.paths.Length
            for (; ((--$rowIndex) -ge 0); ) {
                $pathsList = $this.paths[$columnIndex][$rowIndex]
                if ((-not [JR]::eq($pathsList, $this.basicArrayListUtil.getImmutableInstance_0()))) {
                    [BasicGeographicMapExtractedPathsCacheFactory]::getInstance_0().release_1($pathsList)
                }
            }
        }
    }
    [object] getPathsListFromCacheOnly_1($geographicMapCellPosition) {
        return $this.paths[$geographicMapCellPosition.getColumn_0()][$geographicMapCellPosition.getRow_0()]
        return $null
    }
    [object] getPathsListRunnable_1($geographicMapCellPosition) {
        $pathsList = $this.paths[$geographicMapCellPosition.getColumn_0()][$geographicMapCellPosition.getRow_0()]
        if (([JR]::eq($pathsList, $this.basicArrayListUtil.getImmutableInstance_0()))) {
            $pathsList = $this.createPaths_1($geographicMapCellPosition)
            $this.paths[$geographicMapCellPosition.getColumn_0()][$geographicMapCellPosition.getRow_0()] = $pathsList
        }
        return $pathsList
        return $null
    }
    [object] getEndGeographicMapCellPosition_1($startGeographicMapCellPosition) {
        $endGeographicMapCellPosition = $this.basicArrayListUtil.getRandom_1($this.endList)
        if (([JR]::eq($startGeographicMapCellPosition, $endGeographicMapCellPosition))) {
            $index = [JR]::i32($this.endList.size_0() - 1)
            for (; ($index -ge 0); $index--) {
                $endGeographicMapCellPosition = $this.endList.get_1($index)
                if ((-not [JR]::eq($startGeographicMapCellPosition, $endGeographicMapCellPosition))) {
                    break
                }
            }
        }
        return $endGeographicMapCellPosition
        return $null
    }
    [object] createPaths_1($startGeographicMapCellPosition) {
        if (($this.endList.size_0() -eq 0)) {
            return $this.basicArrayListUtil.getImmutableInstance_0()
        }
        $endGeographicMapCellPosition = $this.getEndGeographicMapCellPosition_1($startGeographicMapCellPosition)
        if (([JR]::isNull($endGeographicMapCellPosition))) {
            return $this.basicArrayListUtil.getImmutableInstance_0()
        }
        if (([JR]::eq($startGeographicMapCellPosition, $endGeographicMapCellPosition))) {
            if ($this.ownerLayer.shouldHandleStartSameAsEnd_0()) {
                return $this.basicArrayListUtil.getImmutableInstance_0()
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Start should not be End: ' + [JR]::str($this.endList.size_0()))))
            }
        }
        $geographicMapCompositeInterface = $this.allBinaryGameLayerManagerP
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        $raceTrackGeographicMap = $geographicMapInterface
        $raceTrackGeographicMapCellTypeFactory = $raceTrackGeographicMap.getGeographicMapCellTypeFactory_0()
        $customMapGenerator = $raceTrackGeographicMap.getCustomMapGenerator_0()
        $customMapGenerator.copyMapIntoCustomMap_0()
        $customMapArray = $customMapGenerator.getCustomMapArray_0()
        $customMapArray[$startGeographicMapCellPosition.getRow_0()][$startGeographicMapCellPosition.getColumn_0()] = $raceTrackGeographicMapCellTypeFactory.getStartType_0()
        $customMapArray[$endGeographicMapCellPosition.getRow_0()][$endGeographicMapCellPosition.getColumn_0()] = $raceTrackGeographicMapCellTypeFactory.getEndType_0()
        $pathFindingInfo = [PathFindingInfoFactory]::getInstance_0().getInstancePathFindingInfo_2($raceTrackGeographicMap, $customMapArray)
        $list = [PathGenerator]::getInstance_0().getInstanceNoCache_3($geographicMapInterface, $pathFindingInfo, 2)
        if (($list.size_0() -lt 1)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Path may have been cleared by clearing caching'))
        }
        return $list
        return $null
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onBuildingEvent_1($event_) {
        $this.clearPaths_0()
    }
    [void] clearPaths_0() {
        $columnIndex = $this.paths.Length
        for (; ((--$columnIndex) -ge 0); ) {
            $rowIndex = $this.paths.Length
            for (; ((--$rowIndex) -ge 0); ) {
                $this.paths[$columnIndex][$rowIndex] = $this.basicArrayListUtil.getImmutableInstance_0()
            }
        }
    }
    [void] reset_0() {
        $this.getConnectedWaypointList_0().clear_0()
        $this.releaseCachedPaths_0()
    }
    [void] visit_1($unitLayer) {
        if ((-not [JR]::eq($unitLayer.getGroupInterface_0()[0], $this.ownerLayer.getGroupInterface_0()[0]))) {
            return
        }
        $size = $this.getConnectedWaypointList_0().size_0()
        if (($size -gt 0)) {
            $unitWaypointBehavior = $unitLayer.getWaypointBehavior_0()
            while (($this.getConnectedWaypointList_0().size_0() -gt 0)) {
                $rtsLayer = $this.getConnectedWaypointList_0().get_1(0)
                if ($rtsLayer.isDestroyed_0()) {
                    $this.getConnectedWaypointList_0().remove_1($rtsLayer)
                } else {
                    $unitLayer.handleCost_1($this.ownerLayer)
                    $unitWaypointBehavior.insertWaypoint_2(0, $rtsLayer)
                    break
                }
            }
        }
    }
}


