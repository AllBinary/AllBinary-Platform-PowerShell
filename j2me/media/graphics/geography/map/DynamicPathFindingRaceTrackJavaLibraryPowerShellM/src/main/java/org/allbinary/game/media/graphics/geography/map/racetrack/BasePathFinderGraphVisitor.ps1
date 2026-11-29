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
        $index = [JR]::i32($startPathFindingNodeList.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $startPathFindingNode = $startPathFindingNodeList.get_1($index)
            $pathList.remove_1($startPathFindingNode.geographicMapCellPosition)
            $pathList.addAt_2(0, $startPathFindingNode.geographicMapCellPosition)
        }
    }
    [object] isValid_1($graphPath) {
        if (((($graphPath.getEdgeList_0().size_0() -gt $this.edgeMinimum) -and ($graphPath.getWeight_0() -lt [long]($this.maxPathWeight))) -and ($graphPath.getWeight_0() -gt [long]($this.minPathWeight)))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] getInvalidReason_1($graphPath) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        if (($graphPath.getEdgeList_0().size_0() -lt $this.edgeMinimum)) {
            $stringBuffer.append_1(('Ignoring Small: ' + [JR]::str($graphPath.getEdgeList_0().size_0())))
        }
        if (($graphPath.getWeight_0() -le [long]($this.minPathWeight))) {
            $stringBuffer.append_1((' Low Weighted Path: ' + [JR]::str($graphPath.getWeight_0())))
        }
        if (($graphPath.getWeight_0() -ge [long]($this.maxPathWeight))) {
            $stringBuffer.append_1((' To High Weighted Path: ' + [JR]::str($graphPath.getWeight_0())))
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


