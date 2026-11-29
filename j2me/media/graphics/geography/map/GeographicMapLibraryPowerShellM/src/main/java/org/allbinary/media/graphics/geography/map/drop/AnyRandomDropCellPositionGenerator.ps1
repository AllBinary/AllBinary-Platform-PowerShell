# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.drop

class AnyRandomDropCellPositionGenerator : BaseDropCellPositionGenerator {
    [object] $list = $null
    [object] $geographicMapInterface = $null

    [void] initFields_AnyRandomDropCellPositionGenerator() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.geographicMapInterface = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [object] jinit_AnyRandomDropCellPositionGenerator_0() {
        $this.jinit_BaseDropCellPositionGenerator_0()
        $this.initFields_AnyRandomDropCellPositionGenerator()
        return $this
    }
    [void] update_2($allBinaryGameLayerManager, $geographicMapInterface_l) {
        $this.geographicMapInterface = $geographicMapInterface_l
        $basicGeographicMapCellPositionFactory = $geographicMapInterface_l.getGeographicMapCellPositionFactory_0()
        $randomFactory = [MyRandomFactory]::getInstance_0()
        $tiledLayer = $geographicMapInterface_l.getAllBinaryTiledLayer_0()
        $total = [JR]::imul($tiledLayer.getColumns_0(), $tiledLayer.getRows_0())
        $randomColumn = 0
        $randomRow = 0
        $geographicMapCellPosition = $null
        $index = $total
        for (; ((--$index) -ge 0); ) {
            $randomColumn = $randomFactory.getAbsoluteNextInt_1($tiledLayer.getColumns_0())
            $randomRow = $randomFactory.getAbsoluteNextInt_1($tiledLayer.getRows_0())
            $geographicMapCellPosition = $basicGeographicMapCellPositionFactory.getAt_2($randomColumn, $randomRow)
            if ($this.isDropAllowedAt_1($geographicMapCellPosition)) {
                $this.list.add_1($geographicMapCellPosition)
            }
        }
    }
    [void] processTick_1($allBinaryLayerManager) {
    }
}


