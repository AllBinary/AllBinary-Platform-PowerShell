# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

class TiledLayerFactory : JObject {

    [void] initFields_TiledLayerFactory() {
    }

    [object] jinit_TiledLayerFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TiledLayerFactory()
        return $this
    }
    [object] getInstance_1($raceTrackData) {
        $mapArray = $raceTrackData.getMapArray_0()
        return [TiledLayer]::new().jinit_TiledLayer_5($mapArray[0].Length, $mapArray.Length, $raceTrackData.getTileSetImage_0(), $raceTrackData.getCellWidth_0(), $raceTrackData.getCellHeight_0())
        return $null
    }
    [object] getMiniInstance_1($raceTrackData) {
        $mapArray = $raceTrackData.getMapArray_0()
        return [TiledLayer]::new().jinit_TiledLayer_5($mapArray[0].Length, $mapArray.Length, $raceTrackData.getMiniTileSetImage_0(), $raceTrackData.getMiniCellWidth_0(), $raceTrackData.getMiniCellHeight_0())
        return $null
    }
}


