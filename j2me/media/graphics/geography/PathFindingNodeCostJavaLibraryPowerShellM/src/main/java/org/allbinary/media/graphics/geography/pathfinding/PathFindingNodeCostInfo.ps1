# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

class PathFindingNodeCostInfo : JObject {
    static [string] $jinterfaces = ' Comparable '
    [object] $pathFindingNodeCostInfoData = $null
    [object] $costFromStartP = 0L
    [object] $costToEndP = 0L
    [object] $totalCostP = 0L

    [void] initFields_PathFindingNodeCostInfo() {
        $this.pathFindingNodeCostInfoData = [PathFindingNodeCostInfoData]::getInstance_0()
    }
    [object] jinit_PathFindingNodeCostInfo_2($costFromStart, $costToGoal) {
        $this.jinit_JObject_0()
        $this.initFields_PathFindingNodeCostInfo()
        $this.costFromStartP = $costFromStart
        $this.costToEndP = $costToGoal
        $this.setCalculatedTotalCost_0()
        return $this
    }
    [void] setCostToEnd_1($costToEnd) {
        $this.costToEndP = $costToEnd
    }
    [void] setTotalCost_1($totalCost) {
        $this.totalCostP = $totalCost
    }
    [void] setCalculatedTotalCost_0() {
        $this.totalCostP = [JR]::i64($this.costFromStartP + $this.costToEndP)
        if (($this.totalCostP -gt [long]($this.pathFindingNodeCostInfoData.MAX_NODE_COST))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Max Cost Exceeded'))
        }
    }
    [void] setCostFromStart_1($cost) {
        $this.costFromStartP = $cost
    }
    [void] addCostFromStart_1($cost) {
        $this.costFromStartP = [JR]::i64($this.costFromStartP + $cost)
    }
    [object] compareTo_1($pathFindingNodeCostInfo) {
        if (($this.totalCostP -lt $pathFindingNodeCostInfo.totalCostP)) {
            return [JR]::i32(-1)
        } elseif (($this.totalCostP -gt $pathFindingNodeCostInfo.totalCostP)) {
            return 1
        }
        return 0
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([JR]::getClass($this).getName_0())
        $stringBuffer.append_1([CommonLabels]::getInstance_0().COLON_SEP)
        $stringBuffer.append_1('CostFromStart: ')
        $stringBuffer.appendlong_1($this.costFromStartP)
        $stringBuffer.append_1(' CostToEnd: ')
        $stringBuffer.appendlong_1($this.costToEndP)
        $stringBuffer.append_1(' TotalCost: ')
        $stringBuffer.appendlong_1($this.totalCostP)
        return $stringBuffer.toString_0()
        return $null
    }
}


