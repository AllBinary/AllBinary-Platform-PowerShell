# Generated Code Do Not Modify
# package org.allbinary.game.layer

class AllBinaryJ2METiledLayer : AllBinaryTiledLayer {
    [object] $tiledLayerP = $null
    [object] $debugColor = 0
    [object] $font2 = $null

    [void] initFields_AllBinaryJ2METiledLayer() {
        $this.font2 = [Font]::getFont_3([Font]::FACE_SYSTEM, [Font]::STYLE_PLAIN, 4)
    }
    [object] jinit_AllBinaryJ2METiledLayer_4($dataId_l, $tiledLayer, $mapTwoDArray, $debugColor_l) {
        $this.jinit_AllBinaryTiledLayer_5($dataId_l, $tiledLayer.getWidth_0(), $tiledLayer.getHeight_0(), $tiledLayer.getCellWidth_0(), $tiledLayer.getCellHeight_0())
        $this.initFields_AllBinaryJ2METiledLayer()
        $this.tiledLayerP = $tiledLayer
        $this.debugColor = $debugColor_l
        $this.setCells_1($mapTwoDArray)
        return $this
    }
    [void] paint_1($graphics) {
        $this.tiledLayerP.paint_1($graphics)
    }
    [void] paintDebug_1($graphics) {
        $font = $graphics.getFont_0()
        $graphics.setFont_1($this.font2)
        $graphics.setColor_1($this.debugColor)
        $x_l = $this.tiledLayerP.getX_0()
        $y_l = $this.tiledLayerP.getY_0()
        $firstColumn = 0
        $firstRow = 0
        $totalColumns = $this.tiledLayerP.getColumns_0()
        $totalRows = $this.tiledLayerP.getRows_0()
        $x0 = $x_l
        $tile = 0
        $tileHeight = $this.tiledLayerP.getCellHeight_0()
        $tileWidth = $this.tiledLayerP.getCellWidth_0()
        $commonSeps = [CommonSeps]::getInstance_0()
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        $rowIndex = $firstRow
        for (; ($rowIndex -lt $totalRows); $null = @($rowIndex++; $y_l = [JR]::i32($y_l + $tileHeight))) {
            $x_l = $x0
            $columnIndex = $firstColumn
            for (; ($columnIndex -lt $totalColumns); $null = @($columnIndex++; $x_l = [JR]::i32($x_l + $tileWidth))) {
                $tile = $this.tiledLayerP.getCell_2($columnIndex, $rowIndex)
                if (($tile -lt 0)) {
                    $tile = $this.tiledLayerP.getAnimatedTile_1($tile)
                }
                if (($tile -eq 0)) {
                    continue
                }
                $tile--
                $stringMaker.delete_2(0, $stringMaker.length_0())
                $graphics.drawString_4($stringMaker.appendint_1($columnIndex).append_1($commonSeps.COMMA).appendint_1($rowIndex).append_1($commonSeps.COLON).appendint_1($tile).toString_0(), [JR]::i32($x_l + 5), [JR]::i32($y_l + 10), 0)
            }
        }
        $graphics.setFont_1($font)
    }
    [void] moveDXY_2($dx, $dy) {
        $this.tiledLayerP.move_2($dx, $dy)
        ([AllBinaryTiledLayer]$this).moveDXY_2([JR]::i32(-$dx), [JR]::i32(-$dy))
    }
    [void] setPosition_3($x_l, $y_l, $z_l) {
        $this.tiledLayerP.setPosition_2($x_l, $y_l)
        ([AllBinaryTiledLayer]$this).setPosition_3([JR]::i32(-$x_l), [JR]::i32(-$y_l), $z_l)
    }
    [object] getTiledLayer_0() {
        return $this.tiledLayerP
        return $null
    }
    [object] getCellWidth_0() {
        return $this.tiledLayerP.getCellWidth_0()
        return $null
    }
    [object] getCellHeight_0() {
        return $this.tiledLayerP.getCellHeight_0()
        return $null
    }
    [object] getCell_2($col, $row) {
        return $this.tiledLayerP.getCell_2($col, $row)
        return $null
    }
    [object] getColumns_0() {
        return $this.tiledLayerP.getColumns_0()
        return $null
    }
    [object] getRows_0() {
        return $this.tiledLayerP.getRows_0()
        return $null
    }
    [void] setCell_3($col, $row, $index) {
        $this.tiledLayerP.setCell_3($col, $row, $index)
    }
    [object] getAnimatedTile_1($animationTileIndex) {
        return $this.tiledLayerP.getAnimatedTile_1($animationTileIndex)
        return $null
    }
}


