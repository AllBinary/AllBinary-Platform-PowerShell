# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack

class BasePathFinderGraphVisitor : PathFinderGraphVisitorBase {
    [object] $geographicMapInterface = $null
    [object] $edgeMinimum = 0
    [object] $minPathWeight = 0
    [object] $maxPathWeight = 0

    [void] initFields_BasePathFinderGraphVisitor() {
    }
    [object] jinit_BasePathFinderGraphVisitor_4($geographicMapInterface_l, $edgeMinimum_l, $minPathWeight_l, $maxPathWeight_l) {
        $this.jinit_PathFinderGraphVisitorBase_0()
        $this.initFields_BasePathFinderGraphVisitor()
        $this.geographicMapInterface = $geographicMapInterface_l
        $this.edgeMinimum = $edgeMinimum_l
        $this.minPathWeight = $minPathWeight_l
        $this.maxPathWeight = $maxPathWeight_l
        return $this
    }
    [void] visit_3($graph, $startPathFindingNodeList, $endPathFindingNodeList) {
    }
    [void] fixPath_3($startPathFindingNodeList, $endPathFindingNodeList, $pathList) {
        $startPathFindingNode = $null
        $index = [JR]::i32($startPathFindingNodeList.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $startPathFindingNode = $startPathFindingNodeList.get_1($index)
            $pathList.remove_1($startPathFindingNode.geographicMapCellPosition)
            $pathList.addAt_2(0, $startPathFindingNode.geographicMapCellPosition)
        }
    }
    [object] isValid_1($graphPath) {
        return $false
        return $null
    }
    [object] getInvalidReason_1($graphPath) {
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
}


