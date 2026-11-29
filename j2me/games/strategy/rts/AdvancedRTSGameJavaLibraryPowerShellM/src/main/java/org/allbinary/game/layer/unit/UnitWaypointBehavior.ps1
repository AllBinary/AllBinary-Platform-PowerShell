# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit

class UnitWaypointBehavior : WaypointBehaviorBase {
    static [string] $jinterfaces = ' WaypointEventListenerInterface '
    [object] $commonSeps = $null
    [object] $unitWaypointStrings = $null
    [object] $longWeaponRange = 0
    [object] $sensorAction = $null
    [object] $completeTimeDelayHelper = $null
    [object] $currentGeographicMapCellHistoryP = $null
    [object] $lastPathGeographicMapCellPosition = $null
    [object] $currentPathGeographicMapCellPosition = $null
    [object] $FAKE_WAYPOINT_LAYER = $null
    [object] $targetList = $null
    [object] $possibleTargetList = $null
    [object] $associatedAdvancedRTSGameLayer = $null
    [object] $moving = $false
    [object] $movingFromStopped = $false
    [object] $waypointPathsListP = $null
    [object] $currentTargetDistance = 0
    [object] $currentTargetLayerInterfaceP = $null
    [object] $trackingWaypoint = $false
    [object] $repeatedToLong = $null

    [void] initFields_UnitWaypointBehavior() {
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.unitWaypointStrings = [UnitWaypointStrings]::getInstance_0()
        $this.longWeaponRange = 0
        $this.sensorAction = [SensorActionFactory]::getInstance_0().ATTACK
        $this.lastPathGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        $this.currentPathGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        $this.moving = $false
        $this.movingFromStopped = $false
        $this.waypointPathsListP = [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
        $this.currentTargetDistance = [JInteger]::MAX_VALUE
        $this.currentTargetLayerInterfaceP = [CollidableDestroyableDamageableLayer]::getNullInstance_0()
        $this.repeatedToLong = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(22000)
    }
    [object] jinit_UnitWaypointBehavior_2($associatedAdvancedRTSGameLayer_l, $fakeWaypoint) {
        $this.jinit_WaypointBehaviorBase_0()
        $this.initFields_UnitWaypointBehavior()
        $this.associatedAdvancedRTSGameLayer = $associatedAdvancedRTSGameLayer_l
        $this.completeTimeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(30000)
        $this.targetList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.possibleTargetList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.setWaypointPathsList_1([BasicArrayListUtil]::getInstance_0().getImmutableInstance_0())
        $this.currentGeographicMapCellHistoryP = [GeographicMapCellHistory]::new().jinit_GeographicMapCellHistory_0()
        $this.FAKE_WAYPOINT_LAYER = $fakeWaypoint
        return $this
    }
    [void] initRange_1($weaponRange) {
        $this.longWeaponRange = [JR]::idiv($weaponRange, 2)
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onWaypointEvent_1($event_) {
        $advancedRTSGameLayer = $event_.getRtsLayer_0()
        $this.associatedAdvancedRTSGameLayer.waypointLogHelperP.onWaypointEvent_2($this.associatedAdvancedRTSGameLayer, $advancedRTSGameLayer)
        if ($this.associatedAdvancedRTSGameLayer.isSelected_0()) {
            $this.addWaypointFromUser_1($advancedRTSGameLayer)
        } elseif ($advancedRTSGameLayer.shouldAddWaypointFromBuilding_0()) {
            $this.addWaypointFromBuilding_1($advancedRTSGameLayer)
        }
    }
    [void] addWaypointFromUser_1($advancedRTSGameLayer) {
    }
    [void] addWaypointFromBuilding_1($advancedRTSGameLayer) {
        if ((([JR]::eq($advancedRTSGameLayer, [PrimaryWaypointHelper]::getInstance_0().getWaypointLayer_0())) -or ([JR]::eq($advancedRTSGameLayer.getParentLayer_0(), $this.associatedAdvancedRTSGameLayer.getParentLayer_0())))) {
            if ((-not $this.targetList.contains_1($advancedRTSGameLayer))) {
                $this.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuilding_2($this.associatedAdvancedRTSGameLayer, $advancedRTSGameLayer)
                if ($advancedRTSGameLayer.isDestroyed_0()) {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Trying to add a dead: ' + [JR]::str($advancedRTSGameLayer))))
                }
                $this.targetList.add_1($advancedRTSGameLayer)
                $this.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuildingList_3($this.associatedAdvancedRTSGameLayer, $advancedRTSGameLayer, $this.targetList)
            }
        }
    }
    [object] isWaypointListEmptyOrOnlyTargets_0() {
        return $false
        return $null
    }
    [object] insertWaypoint_2($index, $rtsLayer) {
        if ($this.canInsertWaypoint_2($index, $rtsLayer)) {
            $this.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypoint_4($this.associatedAdvancedRTSGameLayer, $index, $rtsLayer, $this.getName_0())
            if ($rtsLayer.isDestroyed_0()) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Trying to add a dead: ' + [JR]::str($rtsLayer))))
            }
            $this.targetList.addAt_2($index, $rtsLayer)
            $this.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypointList_5($this.associatedAdvancedRTSGameLayer, $index, $rtsLayer, $this.getName_0(), $this.targetList)
            return $true
        }
        return $false
        return $null
    }
    [void] move_0() {
        if ($this.isMoving_0()) {
            $this.setMovingFromStopped_1($false)
        } else {
            $this.setMovingFromStopped_1($true)
        }
        $this.setMoving_1($false)
    }
    [void] setRandomGeographicMapCellHistory_1($pathsList) {
        $size = $pathsList.size_0()
        $this.associatedAdvancedRTSGameLayer.waypointLogHelperP.setRandomGeographicMapCellHistoryList_2($this.associatedAdvancedRTSGameLayer, $pathsList)
        if (($size -gt 0)) {
            $geographicMapCellPositionBasicArrayList = [BasicArrayListUtil]::getInstance_0().getRandom_1($pathsList)
            $this.setGeographicMapCellHistoryPath_1($geographicMapCellPositionBasicArrayList)
        }
    }
    [void] setGeographicMapCellHistoryPath_1($geographicMapCellPositionBasicArrayList) {
        $this.lastPathGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        if ($this.associatedAdvancedRTSGameLayer.showMoreCaptionStates) {
            $this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2($this.unitWaypointStrings.PATHING, [BasicColorFactory]::getInstance_0().GREEN)
        }
        $this.currentGeographicMapCellHistoryP.init_0()
        $this.associatedAdvancedRTSGameLayer.init_2($this.currentGeographicMapCellHistoryP, $geographicMapCellPositionBasicArrayList)
        $this.setTrackingWaypoint_1($true)
        $this.getCompleteTimeDelayHelper_0().setStartTimeTNT_0()
    }
    [object] canInsertWaypoint_2($index, $rtsLayer) {
        if (($this.targetList.size_0() -gt 4)) {
        } elseif ($this.targetList.contains_1($rtsLayer)) {
        } else {
            return $true
        }
        return $false
        return $null
    }
    [void] addBuildingChase_2($allbinaryLayer, $cellPosition) {
    }
    [void] moveAwayFromBuilding_1($buildingLayer) {
        $geographicMapCellPosition = $this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0()
        $list = $buildingLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0()
        if ($list.contains_1($geographicMapCellPosition)) {
            if ($this.insertWaypoint_2(0, $this.FAKE_WAYPOINT_LAYER)) {
                $this.associatedAdvancedRTSGameLayer.waypointLogHelperP.moveAwayFromBuilding_1($this.associatedAdvancedRTSGameLayer)
                $this.setCurrentTargetLayerInterface_1($this.FAKE_WAYPOINT_LAYER)
                $pathsList = $buildingLayer.getMoveOutOfBuildAreaPath_1($geographicMapCellPosition)
                $this.associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory_1($pathsList)
            }
        }
    }
    [object] needToMove_0() {
        $this.associatedAdvancedRTSGameLayer.waypointLogHelperP.needToMove_2($this.associatedAdvancedRTSGameLayer, $this)
        if ((($this.isTrackingWaypoint_0() -or ([JR]::eq($this.sensorAction, [SensorActionFactory]::getInstance_0().EVADE))) -or (((-not [JR]::eq($this.currentTargetLayerInterfaceP, [CollidableDestroyableDamageableLayer]::getNullInstance_0())) -and ($this.getCurrentTargetDistance_0() -ge [JR]::i32($this.longWeaponRange + $this.currentTargetLayerInterfaceP.getHalfHeight_0())))))) {
            $this.repeatedToLong.setStartTimeTNT_0()
            return $true
        }
        if ($this.repeatedToLong.isTimeTNT_0()) {
            $message = ('Repeating too long: ' + [JR]::str($this.getMovementLogicAsString_0()))
            [ForcedLogUtil]::log_2($message, $this.associatedAdvancedRTSGameLayer)
        }
        return $false
        return $null
    }
    [object] getMovementLogicAsString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('isTrackingWaypoint: ')
        $stringBuffer.appendboolean_1($this.isTrackingWaypoint_0())
        $stringBuffer.append_1(' sensorAction: ')
        $stringBuffer.append_1($this.sensorAction.name)
        $stringBuffer.append_1(' getCurrentTargetLayerInterface: ')
        $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($this.currentTargetLayerInterfaceP))
        if ((-not [JR]::eq($this.currentTargetLayerInterfaceP, [CollidableDestroyableDamageableLayer]::getNullInstance_0()))) {
            $stringBuffer.append_1(' Target Range: ')
            $stringBuffer.appendint_1($this.getCurrentTargetDistance_0())
            $stringBuffer.append_1(' >= ')
            $stringBuffer.appendint_1([JR]::i32($this.longWeaponRange + $this.currentTargetLayerInterfaceP.getHalfHeight_0()))
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [object] isMovingFromStopped_0() {
        return $this.movingFromStopped
        return $null
    }
    [void] setMovingFromStopped_1($movingFromStopped_l) {
        $this.movingFromStopped = $movingFromStopped_l
    }
    [void] setWaypointPathsList_1($waypointPathsList) {
        $this.waypointPathsListP = $waypointPathsList
    }
    [object] getWaypointPathsList_0() {
        return $this.waypointPathsListP
        return $null
    }
    [object] isMoving_0() {
        return $this.moving
        return $null
    }
    [void] setMoving_1($moving_l) {
        $this.moving = $moving_l
    }
    [object] isTrackingWaypoint_0() {
        return $this.trackingWaypoint
        return $null
    }
    [object] getPossibleTargetList_0() {
        return $this.possibleTargetList
        return $null
    }
    [void] setLastPathGeographicMapCellPosition_1($lastPathGeographicMapCellPosition_l) {
        $this.lastPathGeographicMapCellPosition = $lastPathGeographicMapCellPosition_l
    }
    [object] getLastPathGeographicMapCellPosition_0() {
        return $this.lastPathGeographicMapCellPosition
        return $null
    }
    [void] setCurrentPathGeographicMapCellPosition_1($currentPathGeographicMapCellPosition_l) {
        $this.currentPathGeographicMapCellPosition = $currentPathGeographicMapCellPosition_l
    }
    [object] getCurrentPathGeographicMapCellPosition_0() {
        return $this.currentPathGeographicMapCellPosition
        return $null
    }
    [void] setSensorAction_1($sensorAction_l) {
        $this.sensorAction = $sensorAction_l
    }
    [object] getSensorAction_0() {
        return $this.sensorAction
        return $null
    }
    [void] setCurrentTargetLayerInterface_1($currentTargetLayerInterface) {
        $this.currentTargetLayerInterfaceP = $currentTargetLayerInterface
    }
    [object] getCurrentTargetLayerInterface_0() {
        return $this.currentTargetLayerInterfaceP
        return $null
    }
    [void] setCurrentTargetDistance_1($currentTargetDistance_l) {
        $this.currentTargetDistance = $currentTargetDistance_l
    }
    [object] getCurrentTargetDistance_0() {
        return $this.currentTargetDistance
        return $null
    }
    [object] getCompleteTimeDelayHelper_0() {
        return $this.completeTimeDelayHelper
        return $null
    }
    [object] getCurrentGeographicMapCellHistory_0() {
        return $this.currentGeographicMapCellHistoryP
        return $null
    }
    [void] setTrackingWaypoint_1($trackingWaypoint_l) {
        $this.trackingWaypoint = $trackingWaypoint_l
    }
}


