# Generated Code Do Not Modify
# package org.allbinary.game.layer

class WaypointBehaviorBase : JObject {
    static [string] $jinterfaces = ' TickableInterface '
    [object] $ownedWaypointList = $null
    [object] $waypointOverridesAttacking = $false
    [object] $waypoint = $null
    [object] $steeringVisitorList = $null

    [void] initFields_WaypointBehaviorBase() {
        $this.waypointOverridesAttacking = $true
        $this.waypoint = [WaypointBase]::NULL_WAYPOINT_BASE
        $this.steeringVisitorList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_WaypointBehaviorBase_0() {
        $this.jinit_JObject_0()
        $this.initFields_WaypointBehaviorBase()
        $this.ownedWaypointList = [BasicArrayListS]::new().jinit_BasicArrayListS_1(1)
        return $this
    }
    [object] getName_0() {
        return [JR]::getClass($this).getName_0()
        return $null
    }
    [object] isRunning_0() {
        return $false
        return $null
    }
    [void] processTick_1($allBinaryLayerManager) {
    }
    [object] getOwnedWaypointList_0() {
        return $this.ownedWaypointList
        return $null
    }
    [object] getWaypoint_0() {
        return $this.waypoint
        return $null
    }
    [void] setWaypoint_1($waypoint_l) {
        $this.waypoint = $waypoint_l
    }
    [object] getSteeringVisitorList_0() {
        return $this.steeringVisitorList
        return $null
    }
    [object] getMovementLogicAsString_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] isWaypointListEmptyOrOnlyTargets_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] isInSensorRange_2($layerInterface, $targetDistance) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getCurrentTargetLayerInterface_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getCurrentTargetingStateString_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] isTrackingWaypoint_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getCurrentPathGeographicMapCellPosition_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getCurrentGeographicMapCellHistory_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] isWaypointOverridesAttacking_0() {
        return $this.waypointOverridesAttacking
        return $null
    }
    [object] getNextUnvisitedPathGeographicMapCellPosition_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] needToMove_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] setWaypointPathsList_1($waypointPathsList) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [object] getWaypointPathsList_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] setTarget_1($layerInterface) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [void] setTargetWithDistance_2($layerInterface, $anotherTargetDistance) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [void] clearTarget_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [void] updatePathOnTargetMove_1($reason) {
    }
}


