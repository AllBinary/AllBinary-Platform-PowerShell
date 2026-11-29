# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

class SimpleGeographicMap : JObject {
    [object] $commonStrings = $null
    [object] $id = $null
    [object] $name = $null
    [object] $cellTypeIdToGeographicMapCellType = $null
    [object] $tiledLayer = $null
    [object] $foregroundBasicColor = $null
    [object] $backgroundBasicColor = $null
    [object] $geographicMapCellTypeFactory = $null

    [void] initFields_SimpleGeographicMap() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.foregroundBasicColor = [BasicColorFactory]::getInstance_0().NULL_COLOR
        $this.backgroundBasicColor = [BasicColorFactory]::getInstance_0().NULL_COLOR
        $this.geographicMapCellTypeFactory = [GeographicMapCellTypeFactory]::getInstance_0()
    }
    [object] jinit_SimpleGeographicMap_6($id_l, $name_l, $cellTypeIdToGeographicMapCellType_l, $tiledLayer_l, $foregroundBasicColor_l, $backgroundBasicColor_l) {
        $this.jinit_JObject_0()
        $this.initFields_SimpleGeographicMap()
        $this.id = $id_l
        $this.name = $name_l
        $this.cellTypeIdToGeographicMapCellType = $cellTypeIdToGeographicMapCellType_l
        $this.tiledLayer = $tiledLayer_l
        $this.setBackgroundBasicColor_1($backgroundBasicColor_l)
        $this.setForegroundBasicColor_1($foregroundBasicColor_l)
        return $this
    }
    [object] getId_0() {
        return $this.id
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [void] reset_0() {
    }
    [object] getAllBinaryTiledLayer_0() {
        return $this.tiledLayer
        return $null
    }
    [object] getCellTypeAt_1($cellPosition) {
        $i_column = $cellPosition.getColumn_0()
        $i_row = $cellPosition.getRow_0()
        $cellTypeId = $this.tiledLayer.getCell_2($i_column, $i_row)
        if (($cellTypeId -lt 0)) {
            $cellTypeId = $this.tiledLayer.getAnimatedTile_1($cellTypeId)
        }
        return $this.geographicMapCellTypeFactory.get_1($this.cellTypeIdToGeographicMapCellType[$cellTypeId])
        return $null
    }
    [object] getCellTypeFromMapCellTypeInt_1($cellTypeId) {
        return $this.cellTypeIdToGeographicMapCellType[$cellTypeId]
        return $null
    }
    [object] getForegroundBasicColor_0() {
        return $this.foregroundBasicColor
        return $null
    }
    [void] setForegroundBasicColor_1($foregroundBasicColor_l) {
        $this.foregroundBasicColor = $foregroundBasicColor_l
    }
    [object] getBackgroundBasicColor_0() {
        return $this.backgroundBasicColor
        return $null
    }
    [void] setBackgroundBasicColor_1($backgroundBasicColor_l) {
        $this.backgroundBasicColor = $backgroundBasicColor_l
    }
}


