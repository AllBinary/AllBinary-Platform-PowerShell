# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

class BasicGeographicMapFactory : JObject {

    [void] initFields_BasicGeographicMapFactory() {
    }

    [object] jinit_BasicGeographicMapFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicGeographicMapFactory()
        return $this
    }
    [object] getInstance_5($raceTrackInfo, $raceTrackData, $tiledLayerFactoryInterface, $geographicMapCellPositionFactoryInterface, $geographicMapCellTypeFactory) {
        return [BasicGeographicMap]::new().jinit_BasicGeographicMap_9([SmallIntegerSingletonFactory]::getInstance_0().getAt_1([JR]::i32([JR]::i32($raceTrackInfo.getId_0().intValue_0() + 100) + 1)), $raceTrackInfo.getName_0(), $raceTrackData.getCellTypeIdToGeographicMapCellTypeArray_0(), $tiledLayerFactoryInterface.getMiniInstance_1($raceTrackData), [BasicColorFactory]::getInstance_0().CLEAR_COLOR, [BasicColorFactory]::getInstance_0().CLEAR_COLOR, $geographicMapCellPositionFactoryInterface, [GeographicMapCellPositionBaseFactory]::new().jinit_GeographicMapCellPositionBaseFactory_0(), $geographicMapCellTypeFactory)
        return $null
    }
}


