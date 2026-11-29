# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

class NoCacheWaypoint : WaypointBase {
    static [string] $jinterfaces = ' BuildingEventListenerInterface '
    [object] $ownerLayer = $null

    [void] initFields_NoCacheWaypoint() {
    }
    [object] jinit_NoCacheWaypoint_2($ownerLayer_l, $sound_l) {
        $this.jinit_WaypointBase_1($sound_l)
        $this.initFields_NoCacheWaypoint()
        $this.ownerLayer = $ownerLayer_l
        return $this
    }
    [void] setAllBinaryGameLayerManager_1($allBinaryGameLayerManager) {
        ([WaypointBase]$this).setAllBinaryGameLayerManager_1($allBinaryGameLayerManager)
    }
    [void] releaseCachedPaths_0() {
    }
    [object] getPathsListFromCacheOnly_1($geographicMapCellPosition) {
        return [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
        return $null
    }
    [object] getPathsListRunnable_1($geographicMapCellPosition) {
        return $this.createPaths_1($geographicMapCellPosition)
        return $null
    }
    [object] getEndGeographicMapCellPosition_1($startGeographicMapCellPosition) {
        $endList = $this.ownerLayer.getEndGeographicMapCellPositionList_0()
        $endGeographicMapCellPosition = [BasicArrayListUtil]::getInstance_0().getRandom_1($endList)
        if (([JR]::eq($startGeographicMapCellPosition, $endGeographicMapCellPosition))) {
            $index = [JR]::i32($endList.size_0() - 1)
            for (; ($index -ge 0); $index--) {
                $endGeographicMapCellPosition = $endList.get_1($index)
                if ((-not [JR]::eq($startGeographicMapCellPosition, $endGeographicMapCellPosition))) {
                    break
                }
            }
        }
        return $endGeographicMapCellPosition
        return $null
    }
    [object] createPaths_1($startGeographicMapCellPosition) {
        $endGeographicMapCellPosition = $this.getEndGeographicMapCellPosition_1($startGeographicMapCellPosition)
        if (([JR]::isNull($endGeographicMapCellPosition))) {
            return [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
        }
        if (([JR]::eq($startGeographicMapCellPosition, $endGeographicMapCellPosition))) {
            if ($this.ownerLayer.shouldHandleStartSameAsEnd_0()) {
                return [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Start should not be End: ' + [JR]::str($endGeographicMapCellPosition))))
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
    }
    [void] reset_0() {
        $this.getConnectedWaypointList_0().clear_0()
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


