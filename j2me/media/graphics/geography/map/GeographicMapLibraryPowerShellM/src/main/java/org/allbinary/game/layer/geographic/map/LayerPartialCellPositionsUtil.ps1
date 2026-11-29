# Generated Code Do Not Modify
# package org.allbinary.game.layer.geographic.map

class LayerPartialCellPositionsUtil : JObject {
    static [object] $instance = $null

    static LayerPartialCellPositionsUtil() {
        [LayerPartialCellPositionsUtil]::instance = [LayerPartialCellPositionsUtil]::new().jinit_LayerPartialCellPositionsUtil_0()
    }

    [void] initFields_LayerPartialCellPositionsUtil() {
    }

    [object] jinit_LayerPartialCellPositionsUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_LayerPartialCellPositionsUtil()
        return $this
    }
    [object] getAll_3($geographicMapInterface, $layerInterface, $reusableList) {
        $reusableList.clear_0()
        $topLeftGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXYNoThrow_2($layerInterface.getXP_0(), $layerInterface.getYP_0())
        $topRightGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXYNoThrow_2([JR]::i32($layerInterface.getXP_0() + $layerInterface.getWidth_0()), $layerInterface.getYP_0())
        $bottomLeftGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXYNoThrow_2($layerInterface.getXP_0(), [JR]::i32($layerInterface.getYP_0() + $layerInterface.getHeight_0()))
        $bottomRightGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXYNoThrow_2([JR]::i32($layerInterface.getXP_0() + $layerInterface.getWidth_0()), [JR]::i32($layerInterface.getYP_0() + $layerInterface.getHeight_0()))
        if ((-not [JR]::eq($topLeftGeographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $reusableList.add_1($topLeftGeographicMapCellPosition)
        }
        if (((-not [JR]::eq($topRightGeographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION)) -and (-not [JR]::eq($topLeftGeographicMapCellPosition, $topRightGeographicMapCellPosition)))) {
            $reusableList.add_1($topRightGeographicMapCellPosition)
        }
        if (((-not [JR]::eq($bottomLeftGeographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION)) -and (-not $reusableList.contains_1($bottomLeftGeographicMapCellPosition)))) {
            $reusableList.add_1($bottomLeftGeographicMapCellPosition)
        }
        if (((-not [JR]::eq($bottomRightGeographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION)) -and (-not $reusableList.contains_1($bottomRightGeographicMapCellPosition)))) {
            $reusableList.add_1($bottomRightGeographicMapCellPosition)
        }
        return $reusableList
        return $null
    }
    [object] getAllDXY_5($geographicMapInterface, $layerInterface, $dx, $dy, $reusableList) {
        $reusableList.clear_0()
        $topLeftGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXYNoThrow_2([JR]::i32($layerInterface.getXP_0() + $dx), [JR]::i32($layerInterface.getYP_0() + $dy))
        $topRightGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXYNoThrow_2([JR]::i32([JR]::i32($layerInterface.getXP_0() + $layerInterface.getWidth_0()) + $dx), [JR]::i32($layerInterface.getYP_0() + $dy))
        $bottomLeftGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXYNoThrow_2([JR]::i32($layerInterface.getXP_0() + $dx), [JR]::i32([JR]::i32($layerInterface.getYP_0() + $layerInterface.getHeight_0()) + $dy))
        $bottomRightGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXYNoThrow_2([JR]::i32([JR]::i32($layerInterface.getXP_0() + $layerInterface.getWidth_0()) + $dx), [JR]::i32([JR]::i32($layerInterface.getYP_0() + $layerInterface.getHeight_0()) + $dy))
        if ((-not [JR]::eq($topLeftGeographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $reusableList.add_1($topLeftGeographicMapCellPosition)
        }
        if (((-not [JR]::eq($topRightGeographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION)) -and (-not [JR]::eq($topLeftGeographicMapCellPosition, $topRightGeographicMapCellPosition)))) {
            $reusableList.add_1($topRightGeographicMapCellPosition)
        }
        if (((-not [JR]::eq($bottomLeftGeographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION)) -and (-not $reusableList.contains_1($bottomLeftGeographicMapCellPosition)))) {
            $reusableList.add_1($bottomLeftGeographicMapCellPosition)
        }
        if (((-not [JR]::eq($bottomRightGeographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION)) -and (-not $reusableList.contains_1($bottomRightGeographicMapCellPosition)))) {
            $reusableList.add_1($bottomRightGeographicMapCellPosition)
        }
        return $reusableList
        return $null
    }
    static [object] getInstance_0() {
        return [LayerPartialCellPositionsUtil]::instance
        return $null
    }
}


