# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

class WaypointSelectedLogHelper : WaypointLogHelper {
    [object] $logUtil = $null
    [object] $commonSeps = $null
    [object] $stringUtil = $null
    static [object] $instanceC = $null

    static WaypointSelectedLogHelper() {
        [WaypointSelectedLogHelper]::instanceC = [WaypointSelectedLogHelper]::new().jinit_WaypointSelectedLogHelper_0()
    }

    [void] initFields_WaypointSelectedLogHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.stringUtil = [StringUtil]::getInstance_0()
    }

    [object] jinit_WaypointSelectedLogHelper_0() {
        $this.jinit_WaypointLogHelper_0()
        $this.initFields_WaypointSelectedLogHelper()
        return $this
    }
    static [object] getInstance_0() {
        return [WaypointSelectedLogHelper]::instanceC
        return $null
    }
    [void] onWaypointEvent_2($associatedAdvancedRTSGameLayer, $advancedRTSGameLayer) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1(' onWaypointEvent: ')
        $stringBuffer.append_1($advancedRTSGameLayer.getName_0())
        if ((-not [JR]::isNull($advancedRTSGameLayer.getParentLayer_0()))) {
            $stringBuffer.append_1(' With Parent: ')
            $stringBuffer.append_1($advancedRTSGameLayer.getParentLayer_0().getName_0())
        }
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'onWaypointEvent')
    }
    [void] addWaypointFromBuilding_2($associatedAdvancedRTSGameLayer, $advancedRTSGameLayer) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1(' Adding Waypoint: ')
        $stringBuffer.append_1($advancedRTSGameLayer.getName_0())
        if ((-not [JR]::isNull($advancedRTSGameLayer.getParentLayer_0()))) {
            $stringBuffer.append_1(' With Parent: ')
            $stringBuffer.append_1($advancedRTSGameLayer.getParentLayer_0().getName_0())
        }
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: onWaypointEvent')
    }
    [void] addWaypointFromBuildingList_3($associatedAdvancedRTSGameLayer, $advancedRTSGameLayer, $list) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1(' Waypoints: ')
        $stringBuffer.append_1($this.stringUtil.toString_1($list))
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: onWaypointEvent')
    }
    [void] insertWaypoint_4($associatedAdvancedRTSGameLayer, $index, $rtsLayer, $waypointName) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($waypointName)
        $stringBuffer.append_1(' Insert: ')
        $stringBuffer.append_1($rtsLayer.getName_0())
        $stringBuffer.append_1(' for Waypoint: ')
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: insertWaypoint')
    }
    [void] insertWaypointList_5($associatedAdvancedRTSGameLayer, $index, $rtsLayer, $waypointName, $list) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($waypointName)
        $stringBuffer.append_1(' Insert: ')
        $stringBuffer.append_1($rtsLayer.getName_0())
        $stringBuffer.append_1(' Waypoints: ')
        $stringBuffer.append_1($this.stringUtil.toString_1($list))
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: insertWaypoint')
    }
    [void] setRandomGeographicMapCellHistoryList_2($associatedAdvancedRTSGameLayer, $pathsList) {
        $size = $pathsList.size_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0())
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1([CommonLabels]::getInstance_0().START)
        $stringBuffer.appendint_1($size)
        $stringBuffer.append_1(' -> ')
        $stringBuffer.append_1($this.stringUtil.toString_1($pathsList))
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'selected: setRandomGeographicMapCellHistory')
    }
    [void] moveAwayFromBuilding_1($associatedAdvancedRTSGameLayer) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' Trying to move away from building').toString_0(), $this, 'selected: moveAwayFromBuilding')
    }
    [void] needToMove_2($associatedAdvancedRTSGameLayer, $unitWaypointBehavior) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1($unitWaypointBehavior.getMovementLogicAsString_0()).toString_0(), $this, 'needToMove')
    }
    [void] setRandomGeographicMapCellHistory_1($associatedAdvancedRTSGameLayer) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' pathsList is null').toString_0(), $this, 'setRandomGeographicMapCellHistory')
    }
    [void] setCurrentPathGeographicMapCellPosition_3($associatedAdvancedRTSGameLayer, $existingCurrentPathGeographicMapCellPosition, $currentPathGeographicMapCellPosition) {
        if (([JR]::isNull($existingCurrentPathGeographicMapCellPosition))) {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' currentPathGeographicMapCellPosition: ').append_1($this.stringUtil.toString_1($currentPathGeographicMapCellPosition)).toString_0(), $this, 'setCurrentPathGeographicMapCellPosition')
        }
    }
    [void] setNextUnvisitedPathGeographicMapCellPosition_3($associatedAdvancedRTSGameLayer, $existingNextUnvisitedPathGeographicMapCellPosition, $nextUnvisitedPathGeographicMapCellPosition) {
        if ((-not [JR]::eq($existingNextUnvisitedPathGeographicMapCellPosition, $nextUnvisitedPathGeographicMapCellPosition))) {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' nextUnvisitedPathGeographicMapCellPosition: ').append_1($this.stringUtil.toString_1($nextUnvisitedPathGeographicMapCellPosition)).toString_0(), $this, 'setNextUnvisitedPathGeographicMapCellPosition')
        }
    }
}


