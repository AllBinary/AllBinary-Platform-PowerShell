# Generated Code Do Not Modify
# package org.allbinary.game.input.form

class AssignWaypointsUtil : JObject {
    [object] $logUtil = $null
    [object] $WAYPOINT_EVENT = $null
    static [object] $instance = $null

    static AssignWaypointsUtil() {
        [AssignWaypointsUtil]::instance = [AssignWaypointsUtil]::new().jinit_AssignWaypointsUtil_0()
    }

    [void] initFields_AssignWaypointsUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.WAYPOINT_EVENT = [RTSLayerEvent]::new().jinit_RTSLayerEvent_1([NullPathFindingLayer]::NULL_PATH_FINDING_LAYER)
    }

    [object] jinit_AssignWaypointsUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_AssignWaypointsUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [AssignWaypointsUtil]::instance
        return $null
    }
    [void] set_2($unitLayer, $ownerAdvancedRTSGameLayer) {
        try {
            $list = $ownerAdvancedRTSGameLayer.getWaypointBehavior_0().getOwnedWaypointList_0()
            $unitWaypointBehavior = $unitLayer.getWaypointBehavior_0()
            $index = [JR]::i32($list.size_0() - 1)
            for (; ($index -ge 0); $index--) {
                $ownedWaypointLayer = $list.get_1($index)
                $this.WAYPOINT_EVENT.setRtsLayer_1($ownedWaypointLayer)
                $unitWaypointBehavior.onWaypointEvent_1($this.WAYPOINT_EVENT)
            }
            $waypointLayer = [PrimaryWaypointHelper]::getInstance_0().getWaypointLayer_0()
            if ((-not [JR]::eq($waypointLayer, [NullPathFindingLayer]::NULL_PATH_FINDING_LAYER))) {
                $this.WAYPOINT_EVENT.setRtsLayer_1($waypointLayer)
                $unitWaypointBehavior.onWaypointEvent_1($this.WAYPOINT_EVENT)
            }
        } catch {
            $jcaughtN79029 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN79029, [Exception])) {
                $e = $jcaughtN79029
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'set', $e)
            } else {
                throw $jcaughtN79029
            }
        }
    }
}


