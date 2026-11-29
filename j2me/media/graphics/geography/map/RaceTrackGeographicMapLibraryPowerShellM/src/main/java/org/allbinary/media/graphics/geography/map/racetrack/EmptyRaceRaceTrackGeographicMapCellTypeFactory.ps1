# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

class EmptyRaceRaceTrackGeographicMapCellTypeFactory : RaceTrackGeographicMapCellTypeFactory {
    static [object] $instanceC = $null

    static EmptyRaceRaceTrackGeographicMapCellTypeFactory() {
        [EmptyRaceRaceTrackGeographicMapCellTypeFactory]::instanceC = [EmptyRaceRaceTrackGeographicMapCellTypeFactory]::new().jinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory_0()
    }

    [void] initFields_EmptyRaceRaceTrackGeographicMapCellTypeFactory() {
    }
    static [object] getInstance_0() {
        return [EmptyRaceRaceTrackGeographicMapCellTypeFactory]::instanceC
        return $null
    }
    [object] jinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory_0() {
        $this.jinit_RaceTrackGeographicMapCellTypeFactory_0()
        $this.initFields_EmptyRaceRaceTrackGeographicMapCellTypeFactory()
        $commonStrings = [CommonStrings]::getInstance_0()
        $this.EMPTY_CELL_TYPE = [RaceTrackGeographicMapCellType]::new().jinit_RaceTrackGeographicMapCellType_4($commonStrings.EMPTY, 0, [PathFindingNodeCostInfoData]::getInstance_0().MAX_NODE_COST, 1)
        $this.EASY_CELL_TYPE = [RaceTrackGeographicMapCellType]::new().jinit_RaceTrackGeographicMapCellType_4('Easy', 19, 1, 0)
        $this.FINISH_LINE_ROAD_CELL_TYPE = $this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
        return $this
    }
}


