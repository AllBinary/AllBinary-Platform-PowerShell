# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

class MultipassNoCacheWaypoint : WaypointBase {
    static [string] $jinterfaces = ' BuildingEventListenerInterface '
    [object] $logUtil = $null
    [object] $ownerLayer = $null

    [void] initFields_MultipassNoCacheWaypoint() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_MultipassNoCacheWaypoint_2($ownerLayer_l, $sound_l) {
        $this.jinit_WaypointBase_1($sound_l)
        $this.initFields_MultipassNoCacheWaypoint()
        $this.ownerLayer = $ownerLayer_l
        return $this
    }
    [void] setAllBinaryGameLayerManager_1($allBinaryGameLayerManager) {
        ([WaypointBase]$this).setAllBinaryGameLayerManager_1($allBinaryGameLayerManager)
    }
    [void] releaseCachedPaths_0() {
    }
    [object] getPathFindingInfo_1($geographicMapCellPosition) {
        $startGeographicMapCellPosition = $geographicMapCellPosition
        $endGeographicMapCellPosition = $this.getEndGeographicMapCellPosition_1($startGeographicMapCellPosition)
        if (([JR]::isNull($endGeographicMapCellPosition))) {
            return [PathFindingInfo]::NULL_PATH_FINDING_INFO
        }
        if (([JR]::eq($startGeographicMapCellPosition, $endGeographicMapCellPosition))) {
            if ($this.ownerLayer.shouldHandleStartSameAsEnd_0()) {
                return [PathFindingInfo]::NULL_PATH_FINDING_INFO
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
        return $pathFindingInfo
        return $null
    }
    [object] getPathsList_3($geographicMapCellPosition, $pathFindingInfo, $multipassState) {
        try {
            if (([JR]::isNull($pathFindingInfo))) {
                $this.logUtil.putF_3(('pathFindingInfo: ' + [JR]::str($pathFindingInfo)), $this, 'getPathsList')
                return [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
            }
            $geographicMapCompositeInterface = $this.allBinaryGameLayerManagerP
            $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
            $list = [PathGenerator]::getInstance_0().createN_4($geographicMapInterface, $pathFindingInfo, 2, $multipassState)
            if (((-not [JR]::isNull($list)) -and (-not [JR]::eq($list, [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0())))) {
                if (($list.size_0() -lt 1)) {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('Path may have been cleared by clearing caching'))
                }
                return $list
            }
            return [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
        } catch {
            $jcaughtN81059 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81059, [Exception])) {
                $e = $jcaughtN81059
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'getPathsList', $e)
            return [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
            } else {
                throw $jcaughtN81059
            }
        }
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


