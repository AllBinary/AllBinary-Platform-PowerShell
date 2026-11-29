# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview

class GeographicMapTopViewLayerBehavior : TopViewGameLayerBehavior {

    [void] initFields_GeographicMapTopViewLayerBehavior() {
    }
    [object] jinit_GeographicMapTopViewLayerBehavior_1($maxGravityActionIndex_l) {
        $this.jinit_TopViewGameLayerBehavior_1($maxGravityActionIndex_l)
        $this.initFields_GeographicMapTopViewLayerBehavior()
        return $this
    }
    [object] getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6($geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer, $x, $y) {
        return [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        return $null
    }
    [object] getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5($geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition, $velocityProperties, $layer) {
        return [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        return $null
    }
    [object] getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5($geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPositionList, $velocityProperties, $layer) {
        return [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        return $null
    }
    [void] gravity_4($velocityProperties, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition) {
    }
    [void] left_4($geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer) {
    }
    [object] move_6($geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer, $x, $y) {
        return $false
        return $null
    }
    [void] moveAndLand_7($geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition, $velocityProperties, $layer, $x, $y) {
    }
    [void] right_4($geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer) {
    }
    [object] hasSolidBlock_2($geographicMapInterfaceArray, $geographicMapCellTypeArray) {
        $size = $geographicMapInterfaceArray.Length
        $basicTopViewGeographicMapCellTypeFactory = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $basicTopViewGeographicMapCellTypeFactory = $geographicMapInterfaceArray[$index].getGeographicMapCellTypeFactory_0()
            if ($basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE.isType_1($geographicMapCellTypeArray[$index])) {
                return $true
            }
        }
        return $false
        return $null
    }
    [object] isOffMap_2($geographicMapInterfaceArray, $geographicMapCellTypeArray) {
        $size = $geographicMapInterfaceArray.Length
        $basicTopViewGeographicMapCellTypeFactory = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $basicTopViewGeographicMapCellTypeFactory = $geographicMapInterfaceArray[$index].getGeographicMapCellTypeFactory_0()
            if ($basicTopViewGeographicMapCellTypeFactory.OFF_MAP_CELL_TYPE.isType_1($geographicMapCellTypeArray[$index])) {
                return $true
            }
        }
        return $false
        return $null
    }
}


