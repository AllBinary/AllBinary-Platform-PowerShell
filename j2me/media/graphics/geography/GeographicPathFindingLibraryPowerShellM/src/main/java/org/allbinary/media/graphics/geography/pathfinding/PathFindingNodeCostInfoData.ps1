# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

class PathFindingNodeCostInfoData : JObject {
    [object] $MAX_TOTAL_COST = 0
    [object] $MAX_NODE_COST = 0
    static [object] $instance = $null

    static PathFindingNodeCostInfoData() {
        [PathFindingNodeCostInfoData]::instance = [PathFindingNodeCostInfoData]::new().jinit_PathFindingNodeCostInfoData_0()
    }

    [void] initFields_PathFindingNodeCostInfoData() {
        $this.MAX_TOTAL_COST = [JInteger]::MAX_VALUE
        $this.MAX_NODE_COST = [JR]::idiv([JInteger]::MAX_VALUE, 10000)
    }
    static [object] getInstance_0() {
        return [PathFindingNodeCostInfoData]::instance
        return $null
    }
    [object] jinit_PathFindingNodeCostInfoData_0() {
        $this.jinit_JObject_0()
        $this.initFields_PathFindingNodeCostInfoData()
        return $this
    }
}


