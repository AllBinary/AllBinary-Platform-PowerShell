# Generated Code Do Not Modify
# package org.allbinary.game.layer

class WaypointPathRunnable : WaypointPathRunnableBase {
    [object] $logUtil = $null

    [void] initFields_WaypointPathRunnable() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_WaypointPathRunnable_0() {
        $this.jinit_WaypointPathRunnableBase_0()
        $this.initFields_WaypointPathRunnable()
        return $this
    }
    [void] run_0() {
        try {
            $this.pathFindingLayer.getWaypointRunnableLogHelper_0().start_1($this.pathFindingLayer)
            $waypointBehavior = $this.pathFindingLayer.getWaypointBehavior_0()
            $geographicMapCellPosition = $this.pathFindingLayer.getCurrentGeographicMapCellPosition_0()
            if (([JR]::isNull($geographicMapCellPosition))) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('Should never be running here'))
            }
            $waypointBehavior.setWaypointPathsList_1($this.targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathsListRunnable_1($geographicMapCellPosition))
            $this.pathFindingLayer.getWaypointRunnableLogHelper_0().end_1($this.pathFindingLayer)
            [Thread]::sleep_1((15L + (($this.priorityP * 2))))
        } catch {
            $jcaughtN71611 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71611, [Exception])) {
                $e = $jcaughtN71611
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
            $this.setRunning_1($false)
            } else {
                throw $jcaughtN71611
            }
        }
    }
    [object] isDone_0() {
        return $true
        return $null
    }
}


