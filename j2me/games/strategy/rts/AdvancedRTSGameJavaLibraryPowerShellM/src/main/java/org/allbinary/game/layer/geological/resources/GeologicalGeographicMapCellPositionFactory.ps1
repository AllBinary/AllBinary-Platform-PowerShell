# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources

class GeologicalGeographicMapCellPositionFactory : JObject {
    static [string] $jinterfaces = ' GeographicMapCellPositionFactoryInterface '
    [object] $resourcePerMapCellType = $null

    [void] initFields_GeologicalGeographicMapCellPositionFactory() {
    }
    [object] jinit_GeologicalGeographicMapCellPositionFactory_1($resourcePerMapCellType_l) {
        $this.jinit_JObject_0()
        $this.initFields_GeologicalGeographicMapCellPositionFactory()
        $this.resourcePerMapCellType = $resourcePerMapCellType_l
        return $this
    }
    [object] getInstance_7($geographicMapInterface, $i_column, $i_row, $columns, $rows, $width, $height) {
        $tiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0()
        $resources = [JR]::i32($this.resourcePerMapCellType[$tiledLayer.getCell_2($i_column, $i_row)] + [MyRandomFactory]::getInstance_0().getAbsoluteNextInt_1(1000))
        return [GeologicalGeographicMapCellPosition]::new().jinit_GeologicalGeographicMapCellPosition_7($i_column, $i_row, $columns, $rows, $width, $height, [GeologicalResource]::new().jinit_GeologicalResource_1($resources))
        return $null
    }
}


