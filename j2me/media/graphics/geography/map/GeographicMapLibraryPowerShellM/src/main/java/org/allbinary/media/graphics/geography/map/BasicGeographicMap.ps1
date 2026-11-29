# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

class BasicGeographicMap : SimpleGeographicMap {
    static [string] $jinterfaces = ' GeographicMapInterface '
    [object] $mathUtil = $null
    [object] $geographicMapCellPositionFactory = $null
    [object] $geographicMapCellPositionFactoryInterface = $null
    [object] $geographicMapCellTypeFactory = $null
    static [object] $NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = $null

    static BasicGeographicMap() {
        [BasicGeographicMap]::NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = [object[]]::new(0)
    }

    [void] initFields_BasicGeographicMap() {
        $this.mathUtil = [MathUtil]::getInstance_0()
    }
    [object] jinit_BasicGeographicMap_9($id_l, $name_l, $cellTypeIdToGeographicMapCellType_l, $tiledLayer_l, $foregroundBasicColor_l, $backgroundBasicColor_l, $geographicMapCellPositionFactoryInterface_l, $geographicMapCellPositionBaseFactory, $geographicMapCellTypeFactory_l) {
        $this.jinit_SimpleGeographicMap_6($id_l, $name_l, $cellTypeIdToGeographicMapCellType_l, $tiledLayer_l, $foregroundBasicColor_l, $backgroundBasicColor_l)
        $this.initFields_BasicGeographicMap()
        $this.geographicMapCellPositionFactoryInterface = $geographicMapCellPositionFactoryInterface_l
        $this.geographicMapCellPositionFactory = $geographicMapCellPositionBaseFactory.getInstance_1($this)
        $this.geographicMapCellTypeFactory = $geographicMapCellTypeFactory_l
        return $this
    }
    [object] getCellPosition_2($direction, $oldGeographicMapCellPosition) {
        $jswN69613 = $direction
        $jsfN69613 = $false
        $jsdN69613 = -not (($jswN69613 -eq 0) -or ($jswN69613 -eq 1) -or ($jswN69613 -eq 2) -or ($jswN69613 -eq 3))
        do {
        if ($jsfN69613 -or ($jswN69613 -eq 0)) {
            $jsfN69613 = $true
                return $this.geographicMapCellPositionFactory.getAt_2([JR]::i32($oldGeographicMapCellPosition.getColumn_0() - 1), $oldGeographicMapCellPosition.getRow_0())
        }
        if ($jsfN69613 -or ($jswN69613 -eq 1)) {
            $jsfN69613 = $true
                return $this.geographicMapCellPositionFactory.getAt_2([JR]::i32($oldGeographicMapCellPosition.getColumn_0() + 1), $oldGeographicMapCellPosition.getRow_0())
        }
        if ($jsfN69613 -or ($jswN69613 -eq 2)) {
            $jsfN69613 = $true
                return $this.geographicMapCellPositionFactory.getAt_2($oldGeographicMapCellPosition.getColumn_0(), [JR]::i32($oldGeographicMapCellPosition.getRow_0() - 1))
        }
        if ($jsfN69613 -or ($jswN69613 -eq 3)) {
            $jsfN69613 = $true
                return $this.geographicMapCellPositionFactory.getAt_2($oldGeographicMapCellPosition.getColumn_0(), [JR]::i32($oldGeographicMapCellPosition.getRow_0() + 1))
        }
        if ($jsfN69613 -or $jsdN69613) {
            $jsfN69613 = $true
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('Only Four Directions'))
        }
        } while ($false)
        return $null
    }
    [object] getCellPositionNoThrow_2($direction, $oldGeographicMapCellPosition) {
        $jswN70084 = $direction
        $jsfN70084 = $false
        $jsdN70084 = -not (($jswN70084 -eq 0) -or ($jswN70084 -eq 1) -or ($jswN70084 -eq 2) -or ($jswN70084 -eq 3))
        do {
        if ($jsfN70084 -or ($jswN70084 -eq 0)) {
            $jsfN70084 = $true
                if (([JR]::i32($oldGeographicMapCellPosition.getColumn_0() - 1) -ge 0)) {
                    return $this.geographicMapCellPositionFactory.getAt_2([JR]::i32($oldGeographicMapCellPosition.getColumn_0() - 1), $oldGeographicMapCellPosition.getRow_0())
                } else {
                    return [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
                }
        }
        if ($jsfN70084 -or ($jswN70084 -eq 1)) {
            $jsfN70084 = $true
                if (([JR]::i32($oldGeographicMapCellPosition.getColumn_0() + 1) -lt $this.getAllBinaryTiledLayer_0().getColumns_0())) {
                    return $this.geographicMapCellPositionFactory.getAt_2([JR]::i32($oldGeographicMapCellPosition.getColumn_0() + 1), $oldGeographicMapCellPosition.getRow_0())
                } else {
                    return [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
                }
        }
        if ($jsfN70084 -or ($jswN70084 -eq 2)) {
            $jsfN70084 = $true
                if (([JR]::i32($oldGeographicMapCellPosition.getRow_0() - 1) -ge 0)) {
                    return $this.geographicMapCellPositionFactory.getAt_2($oldGeographicMapCellPosition.getColumn_0(), [JR]::i32($oldGeographicMapCellPosition.getRow_0() - 1))
                } else {
                    return [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
                }
        }
        if ($jsfN70084 -or ($jswN70084 -eq 3)) {
            $jsfN70084 = $true
                if (([JR]::i32($oldGeographicMapCellPosition.getRow_0() + 1) -lt $this.getAllBinaryTiledLayer_0().getRows_0())) {
                    return $this.geographicMapCellPositionFactory.getAt_2($oldGeographicMapCellPosition.getColumn_0(), [JR]::i32($oldGeographicMapCellPosition.getRow_0() + 1))
                } else {
                    return [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
                }
        }
        if ($jsfN70084 -or $jsdN70084) {
            $jsfN70084 = $true
                return [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        }
        } while ($false)
        return $null
    }
    [object] isOfFourDirections_2($oldGeographicMapCellPosition, $newGeographicMapCellPosition) {
        $index = 0
        for (; ($index -lt 4); $index++) {
            if (([JR]::eq($newGeographicMapCellPosition, $this.getCellPositionNoThrow_2($index, $oldGeographicMapCellPosition)))) {
                return $true
            }
        }
        return $false
        return $null
    }
    [object] getCellPositionAtXY_2($x, $y) {
        $allBinaryTiledLayer = $this.getAllBinaryTiledLayer_0()
        $i_column = $this.mathUtil.abs_1([JR]::idiv($x, $allBinaryTiledLayer.getCellHeight_0()))
        $i_row = $this.mathUtil.abs_1([JR]::idiv($y, $allBinaryTiledLayer.getCellWidth_0()))
        return $this.geographicMapCellPositionFactory.getAt_2($i_column, $i_row)
        return $null
    }
    [object] getCellPositionAtXYNoThrow_2($x, $y) {
        $allBinaryTiledLayer = $this.getAllBinaryTiledLayer_0()
        $i_column = $this.mathUtil.abs_1([JR]::idiv($x, $allBinaryTiledLayer.getCellHeight_0()))
        $i_row = $this.mathUtil.abs_1([JR]::idiv($y, $allBinaryTiledLayer.getCellWidth_0()))
        if ((($allBinaryTiledLayer.getColumns_0() -gt $i_column) -and ($allBinaryTiledLayer.getRows_0() -gt $i_row))) {
            try {
                return $this.geographicMapCellPositionFactory.getAt_2($i_column, $i_row)
            } catch {
                $jcaughtN71743 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN71743, [Exception])) {
                    $e = $jcaughtN71743
                return [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
                } else {
                    throw $jcaughtN71743
                }
            }
        } else {
            return [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        }
        return $null
    }
    [object] isOnMap_1($geographicMapCellPosition) {
        $allBinaryTiledLayer = $this.getAllBinaryTiledLayer_0()
        $i_column = $geographicMapCellPosition.getColumn_0()
        $i_row = $geographicMapCellPosition.getRow_0()
        if ((($allBinaryTiledLayer.getColumns_0() -gt $i_column) -and ($allBinaryTiledLayer.getRows_0() -gt $i_row))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] getCellPositionAtNoThrow_5($x, $y, $x2, $y2, $geographicMapCellPositionList) {
        $geographicMapCellPositionList.clear_0()
        $allBinaryTiledLayer = $this.getAllBinaryTiledLayer_0()
        $i_columnMin = $this.mathUtil.abs_1([JR]::idiv($x, $allBinaryTiledLayer.getCellHeight_0()))
        $i_rowMin = $this.mathUtil.abs_1([JR]::idiv($y, $allBinaryTiledLayer.getCellWidth_0()))
        $i_columnMax = [JR]::i32($this.mathUtil.abs_1([JR]::idiv($x2, $allBinaryTiledLayer.getCellHeight_0())) + 1)
        $i_rowMax = [JR]::i32($this.mathUtil.abs_1([JR]::idiv($y2, $allBinaryTiledLayer.getCellWidth_0())) + 1)
        $columnIndex = $i_columnMin
        for (; ($columnIndex -lt $i_columnMax); $columnIndex++) {
            $rowIndex = $i_rowMin
            for (; ($rowIndex -lt $i_rowMax); $rowIndex++) {
                if ((($allBinaryTiledLayer.getColumns_0() -gt $columnIndex) -and ($allBinaryTiledLayer.getRows_0() -gt $rowIndex))) {
                    $geographicMapCellPositionList.add_1($this.geographicMapCellPositionFactory.getAt_2($columnIndex, $rowIndex))
                }
            }
        }
        return $geographicMapCellPositionList
        return $null
    }
    [object] getCellPositionsAt_3($layer, $currentCellPositionArray, $cellPositionArray) {
        $hasChanged = $false
        $size = $cellPositionArray.Length
        $size2 = $cellPositionArray[0].Length
        $xPortion = [JR]::idiv($layer.getXP_0(), ([JR]::i32($size - 1)))
        $yPortion = [JR]::idiv($layer.getYP_0(), ([JR]::i32($size - 1)))
        $index = 0
        for (; ($index -lt $size); $index++) {
            $index2 = 0
            for (; ($index2 -lt $size2); $index2++) {
                $x = [JR]::imul($xPortion, $index)
                $y = [JR]::imul($yPortion, $index)
                $cellPositionArray[$index][$index2] = $this.getCellPositionAtXY_2($x, $y)
                if ((-not [JR]::eq($currentCellPositionArray[$index][$index2], $cellPositionArray[$index][$index2]))) {
                    $hasChanged = $true
                }
            }
        }
        return $hasChanged
        return $null
    }
    [object] getCellTypeAtXY_2($x, $y) {
        $cellPosition = $this.getCellPositionAtXY_2($x, $y)
        return $this.getCellTypeAt_1($cellPosition)
        return $null
    }
    [object] getGeographicMapCellPositionFactory_0() {
        return $this.geographicMapCellPositionFactory
        return $null
    }
    [object] getGeographicMapCellPositionFactoryInterface_0() {
        return $this.geographicMapCellPositionFactoryInterface
        return $null
    }
    [object] getGeographicMapCellTypeFactory_0() {
        return $this.geographicMapCellTypeFactory
        return $null
    }
    [object] getId_0() {
        return ([SimpleGeographicMap]$this).getId_0()
        return $null
    }
    [object] getName_0() {
        return ([SimpleGeographicMap]$this).getName_0()
        return $null
    }
    [void] reset_0() {
        ([SimpleGeographicMap]$this).reset_0()
    }
    [object] getAllBinaryTiledLayer_0() {
        return ([SimpleGeographicMap]$this).getAllBinaryTiledLayer_0()
        return $null
    }
    [object] getCellTypeFromMapCellTypeInt_1($cellTypeId) {
        return ([SimpleGeographicMap]$this).getCellTypeFromMapCellTypeInt_1($cellTypeId)
        return $null
    }
    [object] getCellTypeAt_1($cellPosition) {
        return ([SimpleGeographicMap]$this).getCellTypeAt_1($cellPosition)
        return $null
    }
    [object] getForegroundBasicColor_0() {
        return ([SimpleGeographicMap]$this).getForegroundBasicColor_0()
        return $null
    }
    [object] getBackgroundBasicColor_0() {
        return ([SimpleGeographicMap]$this).getBackgroundBasicColor_0()
        return $null
    }
}


