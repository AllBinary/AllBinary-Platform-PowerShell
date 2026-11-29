# Generated Code Do Not Modify
# package org.allbinary.game.layer

class AllBinaryTiledLayerFactory : JObject {
    static [string] $jinterfaces = ' AllBinaryTiledLayerFactoryInterface '

    [void] initFields_AllBinaryTiledLayerFactory() {
    }

    [object] jinit_AllBinaryTiledLayerFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AllBinaryTiledLayerFactory()
        return $this
    }
    [object] getInstance_2($raceTrackInfo, $raceTrackData) {
        $allbinaryTiledLayer = $null
        $tiledLayer = [TiledLayerFactory]::new().jinit_TiledLayerFactory_0().getInstance_1($raceTrackData)
        $allbinaryTiledLayer = [AllBinaryJ2METiledLayer]::new().jinit_AllBinaryJ2METiledLayer_4($raceTrackData.getId_0(), $tiledLayer, $raceTrackData.getMapArray_0(), [BasicColorFactory]::getInstance_0().RED.intValue_0())
        $allbinaryTiledLayer.setCells_1($raceTrackData.getMapArray_0())
        return $allbinaryTiledLayer
        return $null
    }
    [object] getMiniInstance_1($raceTrackData) {
        $smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
        $tiledLayer = [TiledLayerFactory]::new().jinit_TiledLayerFactory_0().getMiniInstance_1($raceTrackData)
        $allbinaryTiledLayer = [AllBinaryJ2METiledLayer]::new().jinit_AllBinaryJ2METiledLayer_4($smallIntegerSingletonFactory.getAt_1([JR]::i32([JR]::i32($raceTrackData.getId_0().intValue_0() + 100) + 1)), $tiledLayer, $raceTrackData.getMapArray_0(), [BasicColorFactory]::getInstance_0().RED.intValue_0())
        $allbinaryTiledLayer.setCells_1($raceTrackData.getMapArray_0())
        return $allbinaryTiledLayer
        return $null
    }
}


