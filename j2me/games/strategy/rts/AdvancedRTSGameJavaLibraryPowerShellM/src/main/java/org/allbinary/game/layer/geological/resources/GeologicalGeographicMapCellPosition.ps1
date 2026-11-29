# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources

class GeologicalGeographicMapCellPosition : GeographicMapCellPosition {
    [object] $geologicalResource = $null

    [void] initFields_GeologicalGeographicMapCellPosition() {
    }
    [object] jinit_GeologicalGeographicMapCellPosition_7($column_l, $row_l, $columns, $rows, $width, $height, $geologicalResource_l) {
        $this.jinit_GeographicMapCellPosition_6($column_l, $row_l, $columns, $rows, $width, $height)
        $this.initFields_GeologicalGeographicMapCellPosition()
        $this.geologicalResource = $geologicalResource_l
        return $this
    }
    [object] getGeologicalResource_0() {
        return $this.geologicalResource
        return $null
    }
}


