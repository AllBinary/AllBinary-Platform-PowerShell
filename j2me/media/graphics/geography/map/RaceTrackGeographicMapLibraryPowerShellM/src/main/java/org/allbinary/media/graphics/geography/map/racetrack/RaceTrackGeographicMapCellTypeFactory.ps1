# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackGeographicMapCellTypeFactory : GeographicMapCellTypeFactory {
    [object] $EMPTY_CELL_TYPE = $null
    [object] $EASY_CELL_TYPE = $null
    [object] $BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = $null
    [object] $BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = $null
    [object] $TOP_LEFT_TURN_ROAD_CELL_TYPE = $null
    [object] $TOP_RIGHT_TURN_ROAD_CELL_TYPE = $null
    [object] $HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = $null
    [object] $VERTICAL_STRAIGHT_ROAD_CELL_TYPE = $null
    [object] $START_LINE_ROAD_CELL_TYPE = $null
    [object] $DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = $null
    [object] $FINISH_LINE_ROAD_CELL_TYPE = $null
    static [object] $instanceC = $null

    static RaceTrackGeographicMapCellTypeFactory() {
        [RaceTrackGeographicMapCellTypeFactory]::instanceC = [RaceTrackGeographicMapCellTypeFactory]::new().jinit_RaceTrackGeographicMapCellTypeFactory_0()
    }

    [void] initFields_RaceTrackGeographicMapCellTypeFactory() {
        $this.EMPTY_CELL_TYPE = [GeographicMapCellType]::new().jinit_GeographicMapCellType_2(0, [JR]::i32(-1))
        $this.EASY_CELL_TYPE = $this.EMPTY_CELL_TYPE
        $this.FINISH_LINE_ROAD_CELL_TYPE = [GeographicMapCellType]::NULL_GEOGRAPHIC_MAP_CELL_TYPE
    }
    static [object] getInstance_0() {
        return [RaceTrackGeographicMapCellTypeFactory]::instanceC
        return $null
    }
    [object] jinit_RaceTrackGeographicMapCellTypeFactory_0() {
        $this.jinit_GeographicMapCellTypeFactory_0()
        $this.initFields_RaceTrackGeographicMapCellTypeFactory()
        $raceTrackGeographicMapCellTypes = [RaceTrackGeographicMapCellTypes]::getInstance_0()
        $this.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE
        $this.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE
        $this.TOP_LEFT_TURN_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes.TOP_LEFT_TURN_ROAD_CELL_TYPE
        $this.TOP_RIGHT_TURN_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes.TOP_RIGHT_TURN_ROAD_CELL_TYPE
        $this.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE
        $this.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes.VERTICAL_STRAIGHT_ROAD_CELL_TYPE
        $this.START_LINE_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes.START_LINE_ROAD_CELL_TYPE
        $this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = $raceTrackGeographicMapCellTypes.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
        return $this
    }
    [object] getStartType_0() {
        return $this.START_LINE_ROAD_CELL_TYPE.getType_0()
        return $null
    }
    [object] getEndType_0() {
        return $this.FINISH_LINE_ROAD_CELL_TYPE.getType_0()
        return $null
    }
    [object] getEmptyType_0() {
        return $this.EMPTY_CELL_TYPE.getType_0()
        return $null
    }
    [object] isPath_1($cellType) {
        if (((-not [JR]::eq($cellType, $this.EMPTY_CELL_TYPE)) -and (-not [JR]::eq($cellType, $this.EASY_CELL_TYPE)))) {
            return $true
        }
        return $false
        return $null
    }
}


