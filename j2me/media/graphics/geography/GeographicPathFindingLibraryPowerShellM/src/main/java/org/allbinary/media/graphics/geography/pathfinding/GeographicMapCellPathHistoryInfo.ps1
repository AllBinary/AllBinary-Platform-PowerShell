# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

class GeographicMapCellPathHistoryInfo : JObject {
    [object] $previousGeographicMapCellPosition = $null
    [object] $previousOnPathGeographicMapCellPosition = $null
    [object] $nextUnvisitedOnPathGeographicMapCellPosition = $null
    [object] $nextOnPathGeographicMapCellPosition = $null
    [object] $nextChosenOnPathGeographicMapCellPosition = $null

    [void] initFields_GeographicMapCellPathHistoryInfo() {
        $this.previousGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        $this.previousOnPathGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        $this.nextUnvisitedOnPathGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        $this.nextOnPathGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        $this.nextChosenOnPathGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
    }

    [object] jinit_GeographicMapCellPathHistoryInfo_0() {
        $this.jinit_JObject_0()
        $this.initFields_GeographicMapCellPathHistoryInfo()
        return $this
    }
    [object] getPreviousGeographicMapCellPosition_0() {
        return $this.previousGeographicMapCellPosition
        return $null
    }
    [void] setPreviousGeographicMapCellPosition_1($previousGeographicMapCellPosition_l) {
        $this.previousGeographicMapCellPosition = $previousGeographicMapCellPosition_l
    }
    [object] getPreviousOnPathGeographicMapCellPosition_0() {
        return $this.previousOnPathGeographicMapCellPosition
        return $null
    }
    [void] setPreviousOnPathGeographicMapCellPosition_1($previousOnPathGeographicMapCellPosition_l) {
        $this.previousOnPathGeographicMapCellPosition = $previousOnPathGeographicMapCellPosition_l
    }
    [object] getNextUnvisitedOnPathGeographicMapCellPosition_0() {
        return $this.nextUnvisitedOnPathGeographicMapCellPosition
        return $null
    }
    [void] setNextUnvisitedOnPathGeographicMapCellPosition_1($nextUnvisitedOnPathGeographicMapCellPosition_l) {
        $this.nextUnvisitedOnPathGeographicMapCellPosition = $nextUnvisitedOnPathGeographicMapCellPosition_l
    }
    [object] getNextOnPathGeographicMapCellPosition_0() {
        return $this.nextOnPathGeographicMapCellPosition
        return $null
    }
    [void] setNextOnPathGeographicMapCellPosition_1($nextOnPathGeographicMapCellPosition_l) {
        $this.nextOnPathGeographicMapCellPosition = $nextOnPathGeographicMapCellPosition_l
    }
    [object] getNextChosenOnPathGeographicMapCellPosition_0() {
        return $this.nextChosenOnPathGeographicMapCellPosition
        return $null
    }
    [void] setNextChosenOnPathGeographicMapCellPosition_1($nextChosenOnPathGeographicMapCellPosition_l) {
        $this.nextChosenOnPathGeographicMapCellPosition = $nextChosenOnPathGeographicMapCellPosition_l
    }
}


