# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

class WorkWaypoint : Waypoint {
    static [object] $ID = $null

    static WorkWaypoint() {
        [WorkWaypoint]::ID = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(25)
    }

    [void] initFields_WorkWaypoint() {
    }
    [object] jinit_WorkWaypoint_1($ownerLayer_l) {
        $this.jinit_Waypoint_2($ownerLayer_l, [WorkSound]::getInstance_0())
        $this.initFields_WorkWaypoint()
        return $this
    }
    [void] visit_1($unitLayer) {
        if ((-not [JR]::eq($unitLayer.getGroupInterface_0()[0], $this.ownerLayer.getGroupInterface_0()[0]))) {
            return
        }
        $size = $this.getConnectedWaypointList_0().size_0()
        if (($size -gt 0)) {
            $occupyList = $this.ownerLayer.getGeographicMapCellPositionArea_0().getOccupyingGeographicMapCellPositionList_0()
            $outOfResources = $true
            $geologicalGeographicMapCellPosition = $null
            $geologicalResource = $null
            $index = $occupyList.size_0()
            for (; ((--$index) -ge 0); ) {
                $geologicalGeographicMapCellPosition = $occupyList.get_1($index)
                $geologicalResource = $geologicalGeographicMapCellPosition.getGeologicalResource_0()
                if (($geologicalResource.getTotal_0() -ge 1)) {
                    $outOfResources = $false
                    $maxResourceLoad = $unitLayer.getMaxResourceLoad_0()
                    $geologicalResource.remove_1($maxResourceLoad)
                    $unitLayer.setLoad_1($maxResourceLoad)
                }
            }
            $waypointInfoHudPaintable = $this.ownerLayer.getHudPaintable_0()
            if (([JR]::eq($this.ownerLayer, $waypointInfoHudPaintable.getRtsLayer_0()))) {
                $waypointInfoHudPaintable.updateSelectionInfo_0()
            }
            if ((-not $outOfResources)) {
                $unitWaypointBehavior = $unitLayer.getWaypointBehavior_0()
                $rtsLayer = $null
                while (($this.getConnectedWaypointList_0().size_0() -gt 0)) {
                    $rtsLayer = $this.getConnectedWaypointList_0().get_1(0)
                    if ($rtsLayer.isDestroyed_0()) {
                        $this.getConnectedWaypointList_0().remove_1($rtsLayer)
                    } else {
                        $unitWaypointBehavior.insertWaypoint_2(0, $rtsLayer)
                        break
                    }
                }
            }
        }
    }
    [object] getType_0() {
        return 2
        return $null
    }
}


