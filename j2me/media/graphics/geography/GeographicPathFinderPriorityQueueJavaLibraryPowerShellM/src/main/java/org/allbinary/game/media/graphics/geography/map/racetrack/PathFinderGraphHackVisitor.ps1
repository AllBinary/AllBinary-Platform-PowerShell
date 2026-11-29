# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack

class PathFinderGraphHackVisitor : BasePathFinderGraphVisitor {

    [void] initFields_PathFinderGraphHackVisitor() {
    }
    [object] jinit_PathFinderGraphHackVisitor_4($geographicMapInterface_l, $edgeMinimum_l, $minPathWeight_l, $maxPathWeight_l) {
        $this.jinit_BasePathFinderGraphVisitor_4($geographicMapInterface_l, $edgeMinimum_l, $minPathWeight_l, $maxPathWeight_l)
        $this.initFields_PathFinderGraphHackVisitor()
        return $this
    }
    [void] visit_3($graph, $startPathFindingNodeList, $endPathFindingNodeList) {
        $this.fixStart_2($graph, $startPathFindingNodeList)
        $this.fixEnd_2($graph, $endPathFindingNodeList)
        $this.fixOverPassEdges_1($graph)
    }
    [void] fixStart_2($graph, $startPathFindingNodeList) {
    }
    [void] fixEnd_2($graph, $endPathFindingNodeList) {
    }
    [void] fixOverPassEdges_1($graph) {
    }
    [void] fixPath_3($startPathFindingNodeList, $endPathFindingNodeList, $pathList) {
    }
    [void] removeOverPassEdges_1($pathList) {
    }
    [object] isValid_1($graphPath) {
        return $false
        return $null
    }
}


