# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.points

class PointsLayerFactory : JObject {
    static [string] $jinterfaces = ' AllBinaryLayerFactoryInterface '
    [object] $points = 0

    [void] initFields_PointsLayerFactory() {
    }
    [object] jinit_PointsLayerFactory_1($points_l) {
        $this.jinit_JObject_0()
        $this.initFields_PointsLayerFactory()
        $this.points = $points_l
        return $this
    }
    [object] getInstance_0() {
        return [PointsLayer]::new().jinit_PointsLayer_1($this.points)
        return $null
    }
}


