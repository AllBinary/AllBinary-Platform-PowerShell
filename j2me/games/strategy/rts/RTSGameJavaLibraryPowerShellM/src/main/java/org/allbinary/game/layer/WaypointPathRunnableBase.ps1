# Generated Code Do Not Modify
# package org.allbinary.game.layer

class WaypointPathRunnableBase : JObject {
    static [string] $jinterfaces = ' RunnableInterface PriorityRunnable '
    [object] $layerDistanceUtil = $null
    [object] $pathFindingLayer = $null
    [object] $targetPathFindingLayer = $null
    [object] $priorityP = 0
    [object] $runningP = $false

    [void] initFields_WaypointPathRunnableBase() {
        $this.layerDistanceUtil = [LayerDistanceUtil]::getInstance_0()
        $this.pathFindingLayer = [NullPathFindingLayer]::NULL_PATH_FINDING_LAYER
        $this.targetPathFindingLayer = [NullPathFindingLayer]::NULL_PATH_FINDING_LAYER
        $this.priorityP = [JInteger]::MAX_VALUE
    }

    [object] jinit_WaypointPathRunnableBase_0() {
        $this.jinit_JObject_0()
        $this.initFields_WaypointPathRunnableBase()
        return $this
    }
    [object] isRunning_0() {
        return $this.runningP
        return $null
    }
    [void] setRunning_1($isRunning) {
        $this.runningP = $isRunning
    }
    [void] setThread_1($thread) {
    }
    [void] setTargetLayer_1($waypointLayer) {
        $this.targetPathFindingLayer = $waypointLayer
        $this.setPriority_0()
    }
    [void] setPriority_0() {
        $pathFindingLayer_l = $this.pathFindingLayer
        $targetLayer = $this.targetPathFindingLayer
        if ((-not [JR]::isNull($targetLayer))) {
            $distance = $this.layerDistanceUtil.getDistance_2($targetLayer, $pathFindingLayer_l)
            $distanceCategory = [JR]::idiv($distance, 70)
            $this.priorityP = $distanceCategory
        }
    }
    [object] getTargetLayer_0() {
        return $this.targetPathFindingLayer
        return $null
    }
    [void] setUnitLayer_1($unitLayer) {
        $this.pathFindingLayer = $unitLayer
    }
    [object] getPriority_0() {
        return $this.priorityP
        return $null
    }
    [object] isDone_0() {
        return $true
        return $null
    }
    [void] run_0() {
    }
    [void] reset_0() {
    }
}


