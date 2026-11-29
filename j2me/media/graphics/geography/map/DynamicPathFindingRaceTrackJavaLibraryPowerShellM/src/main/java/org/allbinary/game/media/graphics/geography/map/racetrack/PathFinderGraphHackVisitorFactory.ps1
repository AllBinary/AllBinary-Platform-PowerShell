# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack

class PathFinderGraphHackVisitorFactory : PathFinderGraphVisitorFactoryBase {
    [object] $edgeMinimum = 0
    [object] $minPathWeight = 0
    [object] $maxPathWeight = 0

    [void] initFields_PathFinderGraphHackVisitorFactory() {
    }
    [object] jinit_PathFinderGraphHackVisitorFactory_3($edgeMinimum_l, $minPathWeight_l, $maxPathWeight_l) {
        $this.jinit_PathFinderGraphVisitorFactoryBase_0()
        $this.initFields_PathFinderGraphHackVisitorFactory()
        $this.edgeMinimum = $edgeMinimum_l
        $this.minPathWeight = $minPathWeight_l
        $this.maxPathWeight = $maxPathWeight_l
        return $this
    }
    [object] getInstance_1($geographicMapInterface) {
        return [PathFinderGraphHackVisitor]::new().jinit_PathFinderGraphHackVisitor_4($geographicMapInterface, $this.edgeMinimum, $this.minPathWeight, $this.maxPathWeight)
        return $null
    }
}


