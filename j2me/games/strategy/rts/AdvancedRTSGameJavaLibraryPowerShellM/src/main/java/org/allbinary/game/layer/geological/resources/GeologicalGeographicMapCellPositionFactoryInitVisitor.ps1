# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources

class GeologicalGeographicMapCellPositionFactoryInitVisitor : JObject {
    static [string] $jinterfaces = ' GeographicMapCellPositionFactoryInitVisitorInterface '

    [void] initFields_GeologicalGeographicMapCellPositionFactoryInitVisitor() {
    }

    [object] jinit_GeologicalGeographicMapCellPositionFactoryInitVisitor_0() {
        $this.jinit_JObject_0()
        $this.initFields_GeologicalGeographicMapCellPositionFactoryInitVisitor()
        return $this
    }
    [void] visit_2($tiledLayer, $cellPosition) {
        $geologicalGeographicMapCellPosition = ($cellPosition)
        $geologicalGeographicMapCellPosition.getGeologicalResource_0().init_0()
    }
}


