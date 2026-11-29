# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackGeographicMapCellTypes : JObject {
    [object] $BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = $null
    [object] $BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = $null
    [object] $TOP_LEFT_TURN_ROAD_CELL_TYPE = $null
    [object] $TOP_RIGHT_TURN_ROAD_CELL_TYPE = $null
    [object] $HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = $null
    [object] $VERTICAL_STRAIGHT_ROAD_CELL_TYPE = $null
    [object] $START_LINE_ROAD_CELL_TYPE = $null
    [object] $DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = $null
    static [object] $instance = $null

    static RaceTrackGeographicMapCellTypes() {
        [RaceTrackGeographicMapCellTypes]::instance = [RaceTrackGeographicMapCellTypes]::new().jinit_RaceTrackGeographicMapCellTypes_0()
    }

    [void] initFields_RaceTrackGeographicMapCellTypes() {
    }
    static [object] getInstance_0() {
        return [RaceTrackGeographicMapCellTypes]::instance
        return $null
    }
    [object] jinit_RaceTrackGeographicMapCellTypes_0() {
        $this.jinit_JObject_0()
        $this.initFields_RaceTrackGeographicMapCellTypes()
        $this.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = [RaceTrackGeographicMapCellType]::new().jinit_RaceTrackGeographicMapCellType_4('Bottom Left Turn', 1, 1, 0)
        $this.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = [RaceTrackGeographicMapCellType]::new().jinit_RaceTrackGeographicMapCellType_4('Bottom Right Turn', 2, 1, 0)
        $this.TOP_LEFT_TURN_ROAD_CELL_TYPE = [RaceTrackGeographicMapCellType]::new().jinit_RaceTrackGeographicMapCellType_4('Top Left Turn', 3, 1, 0)
        $this.TOP_RIGHT_TURN_ROAD_CELL_TYPE = [RaceTrackGeographicMapCellType]::new().jinit_RaceTrackGeographicMapCellType_4('Top Right Turne', 4, 1, 0)
        $this.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = [RaceTrackGeographicMapCellType]::new().jinit_RaceTrackGeographicMapCellType_4('Horizontal Straight', 5, 1, 0)
        $this.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = [RaceTrackGeographicMapCellType]::new().jinit_RaceTrackGeographicMapCellType_4('Vertical Straight', 6, 1, 0)
        $this.START_LINE_ROAD_CELL_TYPE = [RaceTrackGeographicMapCellType]::new().jinit_RaceTrackGeographicMapCellType_4('Start Line', 7, 1, 0)
        $this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = [RaceTrackGeographicMapCellType]::new().jinit_RaceTrackGeographicMapCellType_4('Finish Line', 8, 1, 0)
        return $this
    }
}


