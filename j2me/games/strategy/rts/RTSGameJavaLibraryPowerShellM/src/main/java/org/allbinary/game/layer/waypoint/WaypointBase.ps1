# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

class WaypointBase : JObject {
    static [string] $jinterfaces = ' EventListenerInterface '
    [object] $connectedWaypointList = $null
    [object] $sound = $null
    [object] $allBinaryGameLayerManagerP = $null
    static [object] $NULL_WAYPOINT_BASE = $null

    static WaypointBase() {
        [WaypointBase]::NULL_WAYPOINT_BASE = [WaypointBase]::new().jinit_WaypointBase_1([NoSound]::getInstance_0())
    }

    [void] initFields_WaypointBase() {
        $this.connectedWaypointList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.allBinaryGameLayerManagerP = [AllBinaryGameLayerManager]::getNullInstance_0()
    }
    [object] jinit_WaypointBase_1($sound_l) {
        $this.jinit_JObject_0()
        $this.initFields_WaypointBase()
        $this.sound = $sound_l
        return $this
    }
    [object] getSound_0() {
        return $this.sound
        return $null
    }
    [void] setAllBinaryGameLayerManager_1($allBinaryGameLayerManager) {
        $this.allBinaryGameLayerManagerP = $allBinaryGameLayerManager
    }
    [object] getConnectedWaypointList_0() {
        return $this.connectedWaypointList
        return $null
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [object] getPathFindingInfo_1($geographicMapCellPosition) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getPathsList_3($geographicMapCellPosition, $pathFindingInfo, $multipassState) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getPathsListRunnable_1($geographicMapCellPosition) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getPathsListFromCacheOnly_1($geographicMapCellPosition) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] visit_1($unitLayer) {
    }
    [void] reset_0() {
    }
    [object] getType_0() {
        return 0
        return $null
    }
}


