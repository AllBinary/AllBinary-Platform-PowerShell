# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

class CellPositionsUtil : JObject {
    [object] $reusableSingleThreadedSurroundingList = $null
    [object] $surroundArray = $null
    static [object] $instance = $null

    static CellPositionsUtil() {
        [CellPositionsUtil]::instance = [CellPositionsUtil]::new().jinit_CellPositionsUtil_0()
    }

    [void] initFields_CellPositionsUtil() {
        $this.reusableSingleThreadedSurroundingList = [BasicArrayListS]::new().jinit_BasicArrayListS_1(8)
        $this.surroundArray = [object[]]@([int[]]@([JR]::i32(-1), [JR]::i32(-1)), [int[]]@(0, [JR]::i32(-1)), [int[]]@(1, [JR]::i32(-1)), [int[]]@([JR]::i32(-1), 1), [int[]]@(0, 1), [int[]]@(1, 1), [int[]]@(1, 0), [int[]]@([JR]::i32(-1), 0))
    }

    [object] jinit_CellPositionsUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_CellPositionsUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [CellPositionsUtil]::instance
        return $null
    }
    [object] getAll_5($geographicMapInterface, $topRightGeographicMapCellPosition, $columns, $rows, $reusableList) {
        $reusableList.clear_0()
        $geographicMapCellPositionFactory = $geographicMapInterface.getGeographicMapCellPositionFactory_0()
        $lastColumn = [JR]::i32($topRightGeographicMapCellPosition.getColumn_0() + $columns)
        $lastRow = [JR]::i32($topRightGeographicMapCellPosition.getRow_0() + $rows)
        if ((((($columns -gt 1) -and ($lastColumn -gt $geographicMapInterface.getAllBinaryTiledLayer_0().getColumns_0()))) -or ((($rows -gt 1) -and ($lastRow -gt $geographicMapInterface.getAllBinaryTiledLayer_0().getRows_0()))))) {
            return $reusableList
        }
        $rowIndex = 0
        for (; ($rowIndex -lt $rows); $rowIndex++) {
            $columnIndex = 0
            for (; ($columnIndex -lt $columns); $columnIndex++) {
                $geographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2([JR]::i32($topRightGeographicMapCellPosition.getColumn_0() + $columnIndex), [JR]::i32($topRightGeographicMapCellPosition.getRow_0() + $rowIndex))
                $reusableList.add_1($geographicMapCellPosition)
            }
        }
        return $reusableList
        return $null
    }
    [object] getAllSurrounding_3($geographicMapInterface, $occupyList, $reusableList) {
        $reusableList.clear_0()
        $index = [JR]::i32($occupyList.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $layerGeographicMapCellPosition = $occupyList.get_1($index)
            $surroundingGeographicMapCellPositionList = $this.getAllSurroundingAt_3($geographicMapInterface, $layerGeographicMapCellPosition, $this.reusableSingleThreadedSurroundingList)
            $index2 = [JR]::i32($surroundingGeographicMapCellPositionList.size_0() - 1)
            for (; ($index2 -ge 0); $index2--) {
                $geographicMapCellPosition = $surroundingGeographicMapCellPositionList.get_1($index2)
                if (((-not $reusableList.contains_1($geographicMapCellPosition)) -and (-not $occupyList.contains_1($geographicMapCellPosition)))) {
                    $reusableList.add_1($geographicMapCellPosition)
                }
            }
        }
        return $reusableList
        return $null
    }
    [object] getAllSurroundingAt_3($geographicMapInterface, $layerGeographicMapCellPosition, $reusableSurroundingList) {
        $reusableSurroundingList.clear_0()
        $geographicMapCellPositionFactory = $geographicMapInterface.getGeographicMapCellPositionFactory_0()
        $tiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0()
        $row = 0
        $column = 0
        $index = 0
        for (; ($index -lt 8); $index++) {
            $column = ($layerGeographicMapCellPosition.getColumn_0() + $this.surroundArray[$index][0])
            $row = ($layerGeographicMapCellPosition.getRow_0() + $this.surroundArray[$index][1])
            if ($tiledLayer.isOnTileLayer_2($column, $row)) {
                $geographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2($column, $row)
                $reusableSurroundingList.add_1($geographicMapCellPosition)
            }
        }
        return $reusableSurroundingList
        return $null
    }
}


