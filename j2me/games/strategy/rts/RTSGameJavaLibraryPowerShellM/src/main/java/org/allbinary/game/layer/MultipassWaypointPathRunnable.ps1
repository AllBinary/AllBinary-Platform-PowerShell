# Generated Code Do Not Modify
# package org.allbinary.game.layer

class MultipassWaypointPathRunnable : WaypointPathRunnableBase {
    [object] $logUtil = $null
    [object] $basicArrayListUtil = $null
    [object] $multipassState = $null
    [object] $done = $false
    [object] $list = $null
    [object] $pathFindingInfo = $null
    [object] $FIRST_RUNNABLE = $null
    [object] $SECOND_RUNNABLE = $null
    [object] $END_RUNNABLE = $null
    [object] $ALREADY_ENDED_RUNNABLE = $null
    [object] $currentPassRunnable = $null

    [void] initFields_MultipassWaypointPathRunnable() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicArrayListUtil = [BasicArrayListUtil]::getInstance_0()
        $this.multipassState = [MultipassState]::new().jinit_MultipassState_0()
        $this.done = $false
        $this.list = $this.basicArrayListUtil.getImmutableInstance_0()
        $this.pathFindingInfo = [NullUtil]::getInstance_0().NULL_OBJECT
        $this.FIRST_RUNNABLE = [MultipassWaypointPathRunnable_FirstRunnable]::new().jinit_MultipassWaypointPathRunnable_FirstRunnable_1($this)
        $this.SECOND_RUNNABLE = [MultipassWaypointPathRunnable_SecondRunnable]::new().jinit_MultipassWaypointPathRunnable_SecondRunnable_1($this)
        $this.END_RUNNABLE = [MultipassWaypointPathRunnable_EndRunnable]::new().jinit_MultipassWaypointPathRunnable_EndRunnable_1($this)
        $this.ALREADY_ENDED_RUNNABLE = [MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1]::new().jinit_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1_0()
        $this.currentPassRunnable = $this.FIRST_RUNNABLE
    }
    [object] jinit_MultipassWaypointPathRunnable_0() {
        $this.jinit_WaypointPathRunnableBase_0()
        $this.initFields_MultipassWaypointPathRunnable()
        return $this
    }
    [void] setRunning_1($isRunning) {
        $this.runningP = $isRunning
        if ($this.runningP) {
            $this.reset_0()
            $this.done = $false
        }
    }
    [void] run_0() {
        $logUtil_l = [LogUtil]::getInstance_0()
        try {
            $this.currentPassRunnable.run_0()
        } catch {
            $jcaughtN72264 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72264, [Exception])) {
                $e = $jcaughtN72264
            $commonStrings = [CommonStrings]::getInstance_0()
            $logUtil_l.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
            $this.setRunning_1($false)
            } else {
                throw $jcaughtN72264
            }
        }
    }
    [void] reset2_0() {
        $this.multipassState.step = 0
        $this.multipassState.iteration = 0
        $this.multipassState.iteration2 = 0
        $this.pathFindingInfo = [NullUtil]::getInstance_0().NULL_OBJECT
    }
    [void] finish_0() {
        $this.reset2_0()
        $this.currentPassRunnable = $this.ALREADY_ENDED_RUNNABLE
        $this.done = $true
    }
    [object] isDone_0() {
        return $this.done
        return $null
    }
    [void] reset_0() {
        $this.reset2_0()
        $this.currentPassRunnable = $this.FIRST_RUNNABLE
        $this.done = $false
    }
    [void] processFirstRunnable_0() {
        try {
            $this.pathFindingLayer.getWaypointRunnableLogHelper_0().start_1($this.pathFindingLayer)
            $this.reset2_0()
            $geographicMapCellPosition = $this.pathFindingLayer.getCurrentGeographicMapCellPosition_0()
            if (([JR]::isNull($geographicMapCellPosition))) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('Should never be running here'))
            }
            $this.pathFindingInfo = $this.targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathFindingInfo_1($geographicMapCellPosition)
            $localPathFindingInfo = $this.pathFindingInfo
            $this.list = $this.targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathsList_3($geographicMapCellPosition, $localPathFindingInfo, $this.multipassState)
            if ((-not [JR]::eq($this.list, $this.basicArrayListUtil.getImmutableInstance_0()))) {
                $this.END_RUNNABLE.run_0()
            } else {
                $this.currentPassRunnable = $this.SECOND_RUNNABLE
            }
        } catch {
            $jcaughtN72925 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72925, [Exception])) {
                $e = $jcaughtN72925
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
            $this.setRunning_1($false)
            $this.finish_0()
            } else {
                throw $jcaughtN72925
            }
        }
    }
    [void] processSecondRunnable_0() {
        try {
            $geographicMapCellPosition = $this.pathFindingLayer.getCurrentGeographicMapCellPosition_0()
            $localPathFindingInfo = $this.pathFindingInfo
            $this.list = $this.targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathsList_3($geographicMapCellPosition, $localPathFindingInfo, $this.multipassState)
            if ((-not [JR]::eq($this.list, $this.basicArrayListUtil.getImmutableInstance_0()))) {
                $this.END_RUNNABLE.run_0()
            }
        } catch {
            $jcaughtN73634 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73634, [Exception])) {
                $e = $jcaughtN73634
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
            $this.setRunning_1($false)
            $this.finish_0()
            } else {
                throw $jcaughtN73634
            }
        }
    }
    [void] processEndRunnable_0() {
        try {
            $waypointBehavior = $this.pathFindingLayer.getWaypointBehavior_0()
            $waypointBehavior.setWaypointPathsList_1($this.list)
            $this.pathFindingLayer.getWaypointRunnableLogHelper_0().end_1($this.pathFindingLayer)
        } catch {
            $jcaughtN74129 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74129, [Exception])) {
                $e = $jcaughtN74129
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
            $this.setRunning_1($false)
            } else {
                throw $jcaughtN74129
            }
        }
        $this.finish_0()
    }
}

class MultipassWaypointPathRunnable_FirstRunnable : ARunnable {
    [object] $multipassWaypointPathRunnable = $null

    [void] initFields_MultipassWaypointPathRunnable_FirstRunnable() {
    }
        [object] jinit_MultipassWaypointPathRunnable_FirstRunnable_1($multipassWaypointPathRunnable_l) {
            $this.jinit_ARunnable_0()
            $this.initFields_MultipassWaypointPathRunnable_FirstRunnable()
            $this.multipassWaypointPathRunnable = $multipassWaypointPathRunnable_l
            return $this
        }
        [void] run_0() {
            $this.multipassWaypointPathRunnable.processFirstRunnable_0()
        }
}

class MultipassWaypointPathRunnable_SecondRunnable : ARunnable {
    [object] $multipassWaypointPathRunnable = $null

    [void] initFields_MultipassWaypointPathRunnable_SecondRunnable() {
    }
        [object] jinit_MultipassWaypointPathRunnable_SecondRunnable_1($multipassWaypointPathRunnable_l) {
            $this.jinit_ARunnable_0()
            $this.initFields_MultipassWaypointPathRunnable_SecondRunnable()
            $this.multipassWaypointPathRunnable = $multipassWaypointPathRunnable_l
            return $this
        }
        [void] run_0() {
            $this.multipassWaypointPathRunnable.processSecondRunnable_0()
        }
}

class MultipassWaypointPathRunnable_EndRunnable : ARunnable {
    [object] $multipassWaypointPathRunnable = $null

    [void] initFields_MultipassWaypointPathRunnable_EndRunnable() {
    }
        [object] jinit_MultipassWaypointPathRunnable_EndRunnable_1($multipassWaypointPathRunnable_l) {
            $this.jinit_ARunnable_0()
            $this.initFields_MultipassWaypointPathRunnable_EndRunnable()
            $this.multipassWaypointPathRunnable = $multipassWaypointPathRunnable_l
            return $this
        }
        [void] run_0() {
            $this.multipassWaypointPathRunnable.processEndRunnable_0()
        }
}

class MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1 : ARunnable {

    [void] initFields_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1() {
    }
        [object] jinit_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1_0() {
            $this.jinit_ARunnable_0()
            $this.initFields_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1()
            return $this
        }
        [void] run_0() {
            throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        }
}


