# Generated Code Do Not Modify
# package org.allbinary.game.layer

class AllBinaryTiledLayer : Layer {
    static [string] $jinterfaces = ' NamedInterface PaintableInterface '
    [object] $cellWidth = 0
    [object] $cellHeight = 0
    [object] $halfWidth = 0
    [object] $halfHeight = 0
    [object] $halfCellWidth = 0
    [object] $halfCellHeight = 0
    [object] $dataId = $null

    [void] initFields_AllBinaryTiledLayer() {
    }
    [object] jinit_AllBinaryTiledLayer_5($dataId_l, $width_l, $height_l, $cellWidth_l, $cellHeight_l) {
        $this.jinit_Layer_2(0, 0)
        $this.initFields_AllBinaryTiledLayer()
        $this.dataId = $dataId_l
        $this.setLayerWidth_1($width_l)
        $this.setLayerHeight_1($height_l)
        ([Layer]$this).setPosition_3(0, 0, 0)
        $this.cellWidth = $cellWidth_l
        $this.cellHeight = $cellHeight_l
        $this.halfWidth = (([int]$this.getWidth_0() -shr 1))
        $this.halfHeight = (([int]$this.getHeight_0() -shr 1))
        $this.halfCellWidth = (([int]$cellWidth_l -shr 1))
        $this.halfCellHeight = (([int]$cellHeight_l -shr 1))
        return $this
    }
    [void] setCells_1($mapTwoDArray) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Start: r: ')
        $stringBuffer.appendint_1($mapTwoDArray.Length)
        $stringBuffer.append_1(' c: ')
        $stringBuffer.appendint_1($mapTwoDArray[0].Length)
        $stringBuffer.append_1(' rows: ')
        $stringBuffer.appendint_1($this.getRows_0())
        $stringBuffer.append_1(' columns: ')
        $stringBuffer.appendint_1($this.getColumns_0())
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'setCells')
        $rows = $this.getRows_0()
        $columns = $this.getColumns_0()
        $col = 0
        for (; ($col -lt $columns); $col++) {
            $row = 0
            for (; ($row -lt $rows); $row++) {
                $this.setCell_3($col, $row, $mapTwoDArray[$row][$col])
            }
        }
    }
    [void] updateCells_3($mapTwoDArray, $fromTileId, $toTileId) {
        $rows = $this.getRows_0()
        $columns = $this.getColumns_0()
        $col = 0
        for (; ($col -lt $columns); $col++) {
            $row = 0
            for (; ($row -lt $rows); $row++) {
                if (([JR]::eq($fromTileId, $mapTwoDArray[$row][$col]))) {
                    $mapTwoDArray[$row][$col] = $toTileId
                    $this.setCell_3($col, $row, $mapTwoDArray[$row][$col])
                }
            }
        }
    }
    [object] getName_0() {
        return [JR]::getClass($this).getName_0()
        return $null
    }
    [void] paint_1($graphics) {
    }
    [void] paintThreed_1($graphics) {
    }
    [object] getX2_0() {
        return ($this.x + $this.getWidth_0())
        return $null
    }
    [object] getY2_0() {
        return ($this.y + $this.getHeight_0())
        return $null
    }
    [object] getZ2_0() {
        return [JR]::d2i((($this.z + $this.getDepth_0())))
        return $null
    }
    [object] getCellWidth_0() {
        return $this.cellWidth
        return $null
    }
    [object] getCellHeight_0() {
        return $this.cellHeight
        return $null
    }
    [object] getCell_2($col, $row) {
        return [JR]::i32(-1)
        return $null
    }
    [object] getColumns_0() {
        return [JR]::i32(-1)
        return $null
    }
    [object] getRows_0() {
        return [JR]::i32(-1)
        return $null
    }
    [void] setCell_3($col, $row, $tileIndex) {
    }
    [object] getHalfWidth_0() {
        return $this.halfWidth
        return $null
    }
    [object] getHalfHeight_0() {
        return $this.halfHeight
        return $null
    }
    [object] getDataId_0() {
        return $this.dataId
        return $null
    }
    [object] getHalfCellWidth_0() {
        return $this.halfCellWidth
        return $null
    }
    [object] getHalfCellHeight_0() {
        return $this.halfCellHeight
        return $null
    }
    [object] isOnTileLayer_2($column, $row) {
        if ((((($this.getColumns_0() -gt $column) -and ($this.getRows_0() -gt $row)) -and ($row -ge 0)) -and ($column -ge 0))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] getAnimatedTile_1($animationTileIndex) {
        return $animationTileIndex
        return $null
    }
}


