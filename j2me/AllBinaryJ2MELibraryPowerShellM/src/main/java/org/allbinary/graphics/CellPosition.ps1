# Generated Code Do Not Modify
# package org.allbinary.graphics

class CellPosition : V {
    [object] $id = 0
    [object] $column = 0
    [object] $row = 0

    [void] initFields_CellPosition() {
    }
    [object] jinit_CellPosition_4($column_l, $row_l, $columns, $rows) {
        $this.jinit_V_0()
        $this.initFields_CellPosition()
        $this.column = $column_l
        $this.row = $row_l
        $this.id = [JR]::i32(([JR]::imul($row_l, $columns)) + $column_l)
        return $this
    }
    [object] getColumn_0() {
        return $this.column
        return $null
    }
    [object] getRow_0() {
        return $this.row
        return $null
    }
    [object] toString_0() {
        return [CellPosition]::toStringColRow_2($this.getColumn_0(), $this.getRow_0())
        return $null
    }
    static [object] toStringCellPosition_1($basicGeographicMapCellPosition) {
        return [CellPosition]::toStringColRow_2($basicGeographicMapCellPosition.getColumn_0(), $basicGeographicMapCellPosition.getRow_0())
        return $null
    }
    static [object] toStringColRow_2($i_column, $i_row) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $commonSeps = [CommonSeps]::getInstance_0()
        $stringBuffer.append_1($commonSeps.PARENTHESIS_OPEN)
        $stringBuffer.appendint_1($i_column)
        $stringBuffer.append_1($commonSeps.COMMA)
        $stringBuffer.appendint_1($i_row)
        $stringBuffer.append_1($commonSeps.PARENTHESIS_CLOSE)
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getId_0() {
        return $this.id
        return $null
    }
}


