# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack

class SimplePathFinderGraphVisitorFactory : PathFinderGraphVisitorFactoryBase {
    [object] $edgeMinimum = 0
    [object] $minPathWeight = 0
    [object] $maxPathWeight = 0

    [void] initFields_SimplePathFinderGraphVisitorFactory() {
    }
    [object] jinit_SimplePathFinderGraphVisitorFactory_3($edgeMinimum_l, $minPathWeight_l, $maxPathWeight_l) {
        $this.jinit_PathFinderGraphVisitorFactoryBase_0()
        $this.initFields_SimplePathFinderGraphVisitorFactory()
        $this.edgeMinimum = $edgeMinimum_l
        $this.minPathWeight = $minPathWeight_l
        $this.maxPathWeight = $maxPathWeight_l
        return $this
    }
    [object] getInstance_1($geographicMapInterface) {
        return [BasePathFinderGraphVisitor]::new().jinit_BasePathFinderGraphVisitor_4($geographicMapInterface, $this.edgeMinimum, $this.minPathWeight, $this.maxPathWeight)
        return $null
    }
}


