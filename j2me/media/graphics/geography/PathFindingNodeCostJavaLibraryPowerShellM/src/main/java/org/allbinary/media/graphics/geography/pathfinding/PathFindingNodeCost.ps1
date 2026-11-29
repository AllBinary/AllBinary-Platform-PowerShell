# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

class PathFindingNodeCost : PathFindingNode {
    static [string] $jinterfaces = ' Comparable '
    [object] $commonSeps = $null
    [object] $pathFindingNodeCostInfoP = $null
    static [object] $NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY = $null

    static PathFindingNodeCost() {
        [PathFindingNodeCost]::NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY = [JR]::newArray2('object', 0, 0)
    }

    [void] initFields_PathFindingNodeCost() {
        $this.commonSeps = [CommonSeps]::getInstance_0()
    }
    [object] jinit_PathFindingNodeCost_3($parent_l, $geographicMapCellPosition_l, $pathFindingNodeCostInfo) {
        $this.jinit_PathFindingNode_2($parent_l, $geographicMapCellPosition_l)
        $this.initFields_PathFindingNodeCost()
        $this.pathFindingNodeCostInfoP = $pathFindingNodeCostInfo
        if (([JR]::isNull($this.geographicMapCellPosition))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('No GeographicMapCellPosition'))
        }
        if (([JR]::isNull($this.getPathFindingNodeCostInfo_0()))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('No PathFindingNodeCostInfo'))
        }
        return $this
    }
    [object] getPathFindingNodeCostInfo_0() {
        return $this.pathFindingNodeCostInfoP
        return $null
    }
    [void] setPathFindingNodeCostInfo_1($pathFindingNodeCostInfo) {
        $this.pathFindingNodeCostInfoP = $pathFindingNodeCostInfo
    }
    [object] compareTo_1($pathFindingNodeCost) {
        return $this.pathFindingNodeCostInfoP.compareTo_1($pathFindingNodeCost.pathFindingNodeCostInfoP)
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([JR]::getClass($this).getName_0())
        $stringBuffer.append_1([CommonLabels]::getInstance_0().COLON_SEP)
        $stringBuffer.append_1($this.getPathFindingNodeCostInfo_0().toString_0())
        $stringBuffer.append_1(' Path: ')
        $stringBuffer.append_1($this.geographicMapCellPosition.toString_0())
        $pathFindingNode = $this.parent
        while ((-not [JR]::isNull($pathFindingNode))) {
            $stringBuffer.append_1($pathFindingNode.geographicMapCellPosition.toString_0())
            $stringBuffer.append_1($this.commonSeps.SPACE)
            $pathFindingNode = $pathFindingNode.parent
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


