# Generated Code Do Not Modify
# package org.allbinary.game.view

class TileLayerPositionIntoViewPositionUtil : JObject {

    [void] initFields_TileLayerPositionIntoViewPositionUtil() {
    }

    [object] jinit_TileLayerPositionIntoViewPositionUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_TileLayerPositionIntoViewPositionUtil()
        return $this
    }
    static [void] init_2($gameCanvasInterface, $viewPosition) {
        $geographicMapCompositeInterface = $gameCanvasInterface.getLayerManager_0()
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        $tiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0()
        $viewPosition.setTiledLayer_1($tiledLayer)
    }
}


