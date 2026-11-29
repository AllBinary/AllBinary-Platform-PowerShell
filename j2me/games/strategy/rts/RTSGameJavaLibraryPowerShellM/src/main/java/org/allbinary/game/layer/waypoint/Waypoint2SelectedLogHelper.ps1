# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

class Waypoint2SelectedLogHelper : Waypoint2LogHelper {
    [object] $logUtil = $null
    [object] $commonSeps = $null
    [object] $positionStrings = $null
    [object] $stringUtil = $null
    [object] $ENEMY_POSSIBLE_TARGET = $null
    [object] $CLOSE_RANGE = $null
    [object] $SENSOR_RANGE = $null
    [object] $ONLY_TARGETS = $null
    [object] $SHORTER_THAN_CURRENT_TARGET_DISTANCE = $null
    [object] $CURRENT_TARGET_DESTROYED = $null
    [object] $CURRENT_TARGET_NOT_AVAILABLE = $null
    [object] $PROCESS_POSSIBLE_TARGET = $null
    static [object] $instanceC = $null

    static Waypoint2SelectedLogHelper() {
        [Waypoint2SelectedLogHelper]::instanceC = [Waypoint2SelectedLogHelper]::new().jinit_Waypoint2SelectedLogHelper_0()
    }

    [void] initFields_Waypoint2SelectedLogHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.positionStrings = [PositionStrings]::getInstance_0()
        $this.stringUtil = [StringUtil]::getInstance_0()
        $this.ENEMY_POSSIBLE_TARGET = ' Enemy Possible Target: '
        $this.CLOSE_RANGE = 'closeRange: '
        $this.SENSOR_RANGE = ' sensorRange: '
        $this.ONLY_TARGETS = ' Only Targets: '
        $this.SHORTER_THAN_CURRENT_TARGET_DISTANCE = ' isShorterThanCurrentTargetDistance: '
        $this.CURRENT_TARGET_DESTROYED = ' isCurrentTargetDestroyed: '
        $this.CURRENT_TARGET_NOT_AVAILABLE = ' isCurrentTargetNotAvailable: '
        $this.PROCESS_POSSIBLE_TARGET = 'selected: processPossibleTarget1'
    }

    [object] jinit_Waypoint2SelectedLogHelper_0() {
        $this.jinit_Waypoint2LogHelper_0()
        $this.initFields_Waypoint2SelectedLogHelper()
        return $this
    }
    static [object] getInstance_0() {
        return [Waypoint2SelectedLogHelper]::instanceC
        return $null
    }
    [void] initRange_3($associatedAdvancedRTSGameLayer, $closeRange, $sensorRange) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1($this.CLOSE_RANGE)
        $stringBuffer.appendint_1($closeRange)
        $stringBuffer.append_1($this.SENSOR_RANGE)
        $stringBuffer.appendint_1($sensorRange)
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: initRange')
    }
    [void] processPossibleTarget_6($associatedAdvancedRTSGameLayer, $waypointBehaviorBase, $layerInterface, $anotherTargetDistance, $isShorterThanCurrentTargetDistance, $isCurrentTargetDestroyed) {
        if (($waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets_0() -and $waypointBehaviorBase.isInSensorRange_2($layerInterface, $anotherTargetDistance))) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
            $stringBuffer.append_1($this.ONLY_TARGETS)
            $stringBuffer.appendboolean_1($waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets_0())
            $stringBuffer.append_1($this.SHORTER_THAN_CURRENT_TARGET_DISTANCE)
            $stringBuffer.appendboolean_1($isShorterThanCurrentTargetDistance)
            $stringBuffer.append_1($this.CURRENT_TARGET_DESTROYED)
            $stringBuffer.appendboolean_1($isCurrentTargetDestroyed)
            $stringBuffer.append_1($this.CURRENT_TARGET_NOT_AVAILABLE)
            $stringBuffer.appendboolean_1((([JR]::isNull($waypointBehaviorBase.getCurrentTargetLayerInterface_0()))))
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.PROCESS_POSSIBLE_TARGET)
        }
    }
    [void] processSetTarget_4($associatedAdvancedRTSGameLayer, $waypointBehaviorBase, $layerInterface, $anotherTargetDistance) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($waypointBehaviorBase.getCurrentTargetingStateString_0())
        $stringBuffer.append_1($this.ENEMY_POSSIBLE_TARGET)
        $stringBuffer.append_1($layerInterface.getName_0())
        $stringBuffer.append_1(' anotherTargetDistance: ')
        $stringBuffer.appendint_1($anotherTargetDistance)
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: processPossibleTarget2')
    }
    [void] processPossibleTargetCloser_4($associatedAdvancedRTSGameLayer, $waypointBehaviorBase, $layerInterface, $anotherTargetDistance) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($waypointBehaviorBase.getCurrentTargetingStateString_0())
        $stringBuffer.append_1($this.ENEMY_POSSIBLE_TARGET)
        $stringBuffer.append_1($layerInterface.getName_0())
        $stringBuffer.append_1(' anotherTargetDistance: ')
        $stringBuffer.appendint_1($anotherTargetDistance)
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: processPossibleTarget3')
    }
    [void] setTarget_4($associatedAdvancedRTSGameLayer, $waypointBehaviorBase, $layerInterface, $anotherTargetDistance) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($waypointBehaviorBase.getName_0())
        $stringBuffer.append_1(' targeting: ')
        $stringBuffer.append_1($layerInterface.getName_0())
        $stringBuffer.append_1(' at: ')
        $stringBuffer.appendint_1($anotherTargetDistance)
        $stringBuffer.append_1(' instead of: ')
        $stringBuffer.append_1($waypointBehaviorBase.getCurrentTargetingStateString_0())
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: setTarget')
    }
    [void] setTargetPath_1($associatedAdvancedRTSGameLayer) {
        $this.logUtil.putF_3('Target Destroyed', $this, 'selected: setTargetPath')
    }
    [void] setTargetPathIgnoreNewPath_2($associatedAdvancedRTSGameLayer, $waypointBehaviorBase) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1(' Set Path To Target: ')
        $stringBuffer.append_1($waypointBehaviorBase.getCurrentTargetLayerInterface_0().getName_0())
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($this.stringUtil.toString_1($waypointBehaviorBase.getCurrentTargetLayerInterface_0()))
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: setTargetPath')
    }
    [void] processWaypoint_4($associatedAdvancedRTSGameLayer, $waypointBehaviorBase, $targetLayer, $size) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1(' Size: ')
        $stringBuffer.appendint_1($size)
        $stringBuffer.append_1(' Waypoint: ')
        $stringBuffer.append_1($targetLayer.getName_0())
        $stringBuffer.append_1(' Target: ')
        $stringBuffer.append_1($this.stringUtil.toString_1($waypointBehaviorBase.getCurrentTargetLayerInterface_0()))
        $stringBuffer.append_1(' isTrackingWaypoint: ')
        $stringBuffer.appendboolean_1($waypointBehaviorBase.isTrackingWaypoint_0())
        $stringBuffer.append_1(' WaypointOverridesAttacking: ')
        $stringBuffer.appendboolean_1($waypointBehaviorBase.isWaypointOverridesAttacking_0())
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: processWaypoint')
    }
    [void] processWaypointTracked_2($associatedAdvancedRTSGameLayer, $waypointBehaviorBase) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1(' currentPathGeographicMapCellPosition: ')
        $stringBuffer.append_1($this.stringUtil.toString_1($waypointBehaviorBase.getCurrentPathGeographicMapCellPosition_0()))
        $stringBuffer.append_1(' nextUnvisitedPathGeographicMapCellPosition: ')
        $stringBuffer.append_1($this.stringUtil.toString_1($waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0()))
        $stringBuffer.append_1(' Tracked: ')
        $stringBuffer.append_1($this.stringUtil.toString_1($waypointBehaviorBase.getCurrentGeographicMapCellHistory_0().getTracked_0()))
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: processWaypoint')
    }
    [void] processWaypointTrackedVisit_2($associatedAdvancedRTSGameLayer, $geographicMapCellPosition) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1(' Visited: ')
        $stringBuffer.append_1($this.stringUtil.toString_1($geographicMapCellPosition))
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: processWaypoint')
    }
    [void] processWaypointTrackedWithoutProgress_2($associatedAdvancedRTSGameLayer, $reason) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1($reason).toString_0(), $this, 'turnTo')
    }
    [void] wander_1($associatedAdvancedRTSGameLayer) {
        $this.logUtil.putF_3($associatedAdvancedRTSGameLayer.getName_0(), $this, 'wander')
    }
    [void] targetDestroyed_1($associatedAdvancedRTSGameLayer) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' Target Destroyed').toString_0(), $this, 'selected: processTargeting')
    }
    [void] processTargeting_3($associatedAdvancedRTSGameLayer, $dx, $dy) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($this.positionStrings.DX_LABEL)
        $stringBuffer.appendint_1($dx)
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($this.positionStrings.DY_LABEL)
        $stringBuffer.appendint_1($dy)
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: processTargeting')
    }
    [void] processTargetingNonWayPoint_3($associatedAdvancedRTSGameLayer, $dx, $dy) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1(' Targeting Non Waypoint ')
        $stringBuffer.append_1($this.positionStrings.DX_LABEL)
        $stringBuffer.appendint_1($dx)
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($this.positionStrings.DY_LABEL)
        $stringBuffer.appendint_1($dy)
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: processTargeting')
    }
    [void] removeWaypoint_4($associatedAdvancedRTSGameLayer, $unitWaypointBehavior2, $waypointLayer, $reason) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($unitWaypointBehavior2.getName_0())
        $stringBuffer.append_1(' remove: ')
        $stringBuffer.append_1($waypointLayer.getName_0())
        $stringBuffer.append_1(' because: ')
        $stringBuffer.append_1($reason)
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: removeWaypoint')
    }
    [void] removeWaypointList_3($associatedAdvancedRTSGameLayer, $unitWaypointBehavior2, $list) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($unitWaypointBehavior2.getName_0())
        $stringBuffer.append_1(' Waypoints: ')
        $stringBuffer.append_1($this.stringUtil.toString_1($list))
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: removeWaypoint')
    }
    [void] removeWaypointClear_1($associatedAdvancedRTSGameLayer) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' Clearing removed waypoint').toString_0(), $this, 'selected: removeWaypoint')
    }
    [void] clearTarget_1($associatedAdvancedRTSGameLayer) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' Cleared Target').toString_0(), $this, 'selected: clearTarget')
    }
    [void] addWaypointFromUser_2($associatedAdvancedRTSGameLayer, $advancedRTSGameLayer) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1(' Adding Waypoint to Selected: ')
        $stringBuffer.append_1($advancedRTSGameLayer.getName_0())
        if ((-not [JR]::isNull($advancedRTSGameLayer.getParentLayer_0()))) {
            $stringBuffer.append_1(' With Parent: ')
            $stringBuffer.append_1($advancedRTSGameLayer.getParentLayer_0().getName_0())
        }
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: onWaypointEvent')
    }
    [void] targetMovedSoRetarget_1($associatedAdvancedRTSGameLayer) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' - target moved so retargeting').toString_0(), $this, 'turnTo')
    }
}


