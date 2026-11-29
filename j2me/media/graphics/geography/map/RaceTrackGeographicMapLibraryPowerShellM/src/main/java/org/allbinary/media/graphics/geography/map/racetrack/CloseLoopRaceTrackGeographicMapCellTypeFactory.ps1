# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

class CloseLoopRaceTrackGeographicMapCellTypeFactory : RaceTrackGeographicMapCellTypeFactory {
    static [object] $instanceC = $null

    static CloseLoopRaceTrackGeographicMapCellTypeFactory() {
        [CloseLoopRaceTrackGeographicMapCellTypeFactory]::instanceC = [CloseLoopRaceTrackGeographicMapCellTypeFactory]::new().jinit_CloseLoopRaceTrackGeographicMapCellTypeFactory_0()
    }

    [void] initFields_CloseLoopRaceTrackGeographicMapCellTypeFactory() {
    }
    static [object] getInstance_0() {
        return [CloseLoopRaceTrackGeographicMapCellTypeFactory]::instanceC
        return $null
    }
    [object] jinit_CloseLoopRaceTrackGeographicMapCellTypeFactory_0() {
        $this.jinit_RaceTrackGeographicMapCellTypeFactory_0()
        $this.initFields_CloseLoopRaceTrackGeographicMapCellTypeFactory()
        $this.EMPTY_CELL_TYPE = [EmptyRaceRaceTrackGeographicMapCellTypeFactory]::getInstance_0().EMPTY_CELL_TYPE
        $this.EASY_CELL_TYPE = $this.EMPTY_CELL_TYPE
        $this.FINISH_LINE_ROAD_CELL_TYPE = $this.START_LINE_ROAD_CELL_TYPE
        return $this
    }
}


