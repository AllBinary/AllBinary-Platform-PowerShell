# Generated Code Do Not Modify
# package org.allbinary.game.layer.geographic.map

class LayerCoveringCellPositionsUtil : JObject {
    [object] $cellPositionsUtil = $null
    static [object] $instance = $null

    static LayerCoveringCellPositionsUtil() {
        [LayerCoveringCellPositionsUtil]::instance = [LayerCoveringCellPositionsUtil]::new().jinit_LayerCoveringCellPositionsUtil_0()
    }

    [void] initFields_LayerCoveringCellPositionsUtil() {
        $this.cellPositionsUtil = [CellPositionsUtil]::getInstance_0()
    }

    [object] jinit_LayerCoveringCellPositionsUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_LayerCoveringCellPositionsUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [LayerCoveringCellPositionsUtil]::instance
        return $null
    }
    [object] getAllXY_5($geographicMapInterface, $layerInterface, $x, $y, $reusableList) {
        $topLeftGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXY_2($x, $y)
        return $this.getAll_4($geographicMapInterface, $topLeftGeographicMapCellPosition, $layerInterface, $reusableList)
        return $null
    }
    [object] getAll_4($geographicMapInterface, $topLeftGeographicMapCellPosition, $layerInterface, $reusableList) {
        $reusableList.clear_0()
        $columns = [JR]::idiv($layerInterface.getWidth_0(), $geographicMapInterface.getAllBinaryTiledLayer_0().getCellWidth_0())
        $rows = [JR]::idiv($layerInterface.getHeight_0(), $geographicMapInterface.getAllBinaryTiledLayer_0().getCellHeight_0())
        if (($columns -eq 0)) {
            $columns = 1
        }
        if (($rows -eq 0)) {
            $rows = 1
        }
        return $this.cellPositionsUtil.getAll_5($geographicMapInterface, $topLeftGeographicMapCellPosition, $columns, $rows, $reusableList)
        return $null
    }
}


