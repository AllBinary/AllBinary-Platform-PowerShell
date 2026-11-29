# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

class SimpleGeographicMapCellPositionFactory : JObject {
    static [string] $jinterfaces = ' GeographicMapCellPositionFactoryInterface '
    static [object] $NULL_GEOGRAPHIC_MAP_CELL_POSITION = $null

    static SimpleGeographicMapCellPositionFactory() {
        [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION = [GeographicMapCellPosition]::new().jinit_GeographicMapCellPosition_6([JR]::i32(-1), [JR]::i32(-1), [JR]::i32(-1), [JR]::i32(-1), [JR]::i32(-1), [JR]::i32(-1))
    }

    [void] initFields_SimpleGeographicMapCellPositionFactory() {
    }

    [object] jinit_SimpleGeographicMapCellPositionFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_SimpleGeographicMapCellPositionFactory()
        return $this
    }
    [object] getInstance_7($geographicMapInterface, $i_column, $i_row, $columns, $rows, $width, $height) {
        return [GeographicMapCellPosition]::new().jinit_GeographicMapCellPosition_6($i_column, $i_row, $columns, $rows, $width, $height)
        return $null
    }
}


