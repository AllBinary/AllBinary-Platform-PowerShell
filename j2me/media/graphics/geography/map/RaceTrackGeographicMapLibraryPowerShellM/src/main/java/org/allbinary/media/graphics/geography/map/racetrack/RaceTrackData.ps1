# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackData : JObject {
    [object] $tileSetImage = $null
    [object] $miniTileSetImage = $null
    [object] $cellWidth = 0
    [object] $cellHeight = 0
    [object] $miniCellWidth = 0
    [object] $miniCellHeight = 0
    [object] $mapArray = $null
    [object] $cellTypeIdToGeographicMapCellTypeArray = $null
    [object] $NO_OVER_PASSES_ARRAY = $null
    [object] $overPassGeographicMapCellPositionArray = $null
    [object] $id = $null

    [void] initFields_RaceTrackData() {
        $this.tileSetImage = [NullImage]::NULL_IMAGE
        $this.miniTileSetImage = [NullImage]::NULL_IMAGE
        $this.cellWidth = 0
        $this.cellHeight = 0
        $this.miniCellWidth = 0
        $this.miniCellHeight = 0
        $this.mapArray = [NullUtil]::getInstance_0().NULL_INT_ARRAY_ARRAY
        $this.cellTypeIdToGeographicMapCellTypeArray = [NullUtil]::getInstance_0().NULL_INT_ARRAY
        $this.NO_OVER_PASSES_ARRAY = [object[]]::new(0)
        $this.overPassGeographicMapCellPositionArray = $this.NO_OVER_PASSES_ARRAY
    }
    [object] jinit_RaceTrackData_7($id_l, $cellWidth_l, $cellHeight_l, $miniCellWidth_l, $miniCellHeight_l, $cellTypeIdToGeographicMapCellTypeArray_l, $mapArray_l) {
        $this.jinit_JObject_0()
        $this.initFields_RaceTrackData()
        $this.id = $id_l
        $this.cellWidth = $cellWidth_l
        $this.cellHeight = $cellHeight_l
        $this.miniCellWidth = $miniCellWidth_l
        $this.miniCellHeight = $miniCellHeight_l
        $this.mapArray = $mapArray_l
        $this.cellTypeIdToGeographicMapCellTypeArray = $cellTypeIdToGeographicMapCellTypeArray_l
        return $this
    }
    [void] setMapArray_1($mapArray_l) {
        $this.mapArray = $mapArray_l
    }
    [object] getMapArray_0() {
        return $this.mapArray
        return $null
    }
    [void] setCellTypeIdToGeographicMapCellTypeArray_1($cellTypeIdToGeographicMapCellTypeArray_l) {
        $this.cellTypeIdToGeographicMapCellTypeArray = $cellTypeIdToGeographicMapCellTypeArray_l
    }
    [object] getCellTypeIdToGeographicMapCellTypeArray_0() {
        return $this.cellTypeIdToGeographicMapCellTypeArray
        return $null
    }
    [void] setCellWidth_1($cellWidth_l) {
        $this.cellWidth = $cellWidth_l
    }
    [object] getCellWidth_0() {
        return $this.cellWidth
        return $null
    }
    [void] setCellHeight_1($cellHeight_l) {
        $this.cellHeight = $cellHeight_l
    }
    [object] getCellHeight_0() {
        return $this.cellHeight
        return $null
    }
    [object] getOverPassGeographicMapCellPositionArray_0() {
        return $this.overPassGeographicMapCellPositionArray
        return $null
    }
    [void] setOverPassGeographicMapCellPositionArray_1($overPassGeographicMapCellPositionArray_l) {
        $this.overPassGeographicMapCellPositionArray = $overPassGeographicMapCellPositionArray_l
    }
    [object] getTileSetImage_0() {
        return $this.tileSetImage
        return $null
    }
    [void] setTileSetImage_1($tileSetImage_l) {
        $this.tileSetImage = $tileSetImage_l
    }
    [object] getMiniTileSetImage_0() {
        return $this.miniTileSetImage
        return $null
    }
    [void] setMiniTileSetImage_1($miniTileSetImage_l) {
        $this.miniTileSetImage = $miniTileSetImage_l
    }
    [object] getMiniCellWidth_0() {
        return $this.miniCellWidth
        return $null
    }
    [void] setMiniCellWidth_1($miniCellWidth_l) {
        $this.miniCellWidth = $miniCellWidth_l
    }
    [object] getMiniCellHeight_0() {
        return $this.miniCellHeight
        return $null
    }
    [void] setMiniCellHeight_1($miniCellHeight_l) {
        $this.miniCellHeight = $miniCellHeight_l
    }
    [void] setId_1($id_l) {
        $this.id = $id_l
    }
    [object] getId_0() {
        return $this.id
        return $null
    }
}


