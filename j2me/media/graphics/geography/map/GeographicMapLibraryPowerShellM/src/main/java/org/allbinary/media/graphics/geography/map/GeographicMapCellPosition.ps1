# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

class GeographicMapCellPosition : CellPosition {
    [object] $point = $null
    [object] $midPoint = $null

    [void] initFields_GeographicMapCellPosition() {
    }
    [object] jinit_GeographicMapCellPosition_6($column_l, $row_l, $columns, $rows, $width, $height) {
        $this.jinit_CellPosition_4($column_l, $row_l, $columns, $rows)
        $this.initFields_GeographicMapCellPosition()
        $x = [JR]::imul($this.getColumn_0(), $width)
        $y = [JR]::imul($this.getRow_0(), $height)
        $pointFactory = [PointFactory]::getInstance_0()
        $this.point = $pointFactory.createXY_2($x, $y)
        $this.midPoint = $pointFactory.createXY_2([JR]::i32($x + (([int]$width -shr 1))), [JR]::i32($y + (([int]$height -shr 1))))
        return $this
    }
    [object] getPoint_0() {
        return $this.point
        return $null
    }
    [object] getMidPoint_0() {
        return $this.midPoint
        return $null
    }
    [void] setMidPoint_1($midPoint_l) {
        $this.midPoint = $midPoint_l
    }
}


