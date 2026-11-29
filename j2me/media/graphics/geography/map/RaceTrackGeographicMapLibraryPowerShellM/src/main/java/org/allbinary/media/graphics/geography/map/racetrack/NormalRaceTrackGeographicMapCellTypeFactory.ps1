# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

class NormalRaceTrackGeographicMapCellTypeFactory : RaceTrackGeographicMapCellTypeFactory {
    static [object] $instanceC = $null

    static NormalRaceTrackGeographicMapCellTypeFactory() {
        [NormalRaceTrackGeographicMapCellTypeFactory]::instanceC = [NormalRaceTrackGeographicMapCellTypeFactory]::new().jinit_NormalRaceTrackGeographicMapCellTypeFactory_0()
    }

    [void] initFields_NormalRaceTrackGeographicMapCellTypeFactory() {
    }
    static [object] getInstance_0() {
        return [NormalRaceTrackGeographicMapCellTypeFactory]::instanceC
        return $null
    }
    [object] jinit_NormalRaceTrackGeographicMapCellTypeFactory_0() {
        $this.jinit_RaceTrackGeographicMapCellTypeFactory_0()
        $this.initFields_NormalRaceTrackGeographicMapCellTypeFactory()
        $this.EMPTY_CELL_TYPE = [EmptyRaceRaceTrackGeographicMapCellTypeFactory]::getInstance_0().EMPTY_CELL_TYPE
        $this.EASY_CELL_TYPE = $this.EMPTY_CELL_TYPE
        $this.FINISH_LINE_ROAD_CELL_TYPE = $this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
        return $this
    }
}


