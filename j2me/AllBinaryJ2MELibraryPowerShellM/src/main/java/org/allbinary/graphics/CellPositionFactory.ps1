# Generated Code Do Not Modify
# package org.allbinary.graphics

class CellPositionFactory : JObject {
    [object] $logUtil = $null
    [object] $NONE = $null
    [object] $cellPositionArray = $null
    [object] $columns = 0
    [object] $rows = 0
    static [object] $SINGLETON = $null

    static CellPositionFactory() {
        [CellPositionFactory]::SINGLETON = [CellPositionFactory]::new().jinit_CellPositionFactory_0()
    }

    [void] initFields_CellPositionFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.NONE = [CellPosition]::new().jinit_CellPosition_4([JR]::i32(-1), [JR]::i32(-1), [JR]::i32(-1), [JR]::i32(-1))
        $this.cellPositionArray = [JR]::newArray2('object', 0, 0)
    }
    static [object] getInstance_0() {
        return [CellPositionFactory]::SINGLETON
        return $null
    }
    [object] jinit_CellPositionFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CellPositionFactory()
        return $this
    }
    [void] init_2($columns_l, $rows_l) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Init: columns: ')
        $stringBuffer.appendint_1($columns_l)
        $stringBuffer.append_1(' rows: ')
        $stringBuffer.appendint_1($rows_l)
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $commonStrings.INIT)
        $this.cellPositionArray = [JR]::newArray2('object', $columns_l, $rows_l)
        $this.columns = $columns_l
        $this.rows = $rows_l
        $column = 0
        for (; ($column -lt $columns_l); $column++) {
            $row = 0
            for (; ($row -lt $rows_l); $row++) {
                $this.createInstance_2($column, $row)
            }
        }
    }
    [object] getInstanceColRow_2($i_column, $i_row) {
        try {
            return $this.cellPositionArray[$i_column][$i_row]
        } catch {
            $jcaughtN67395 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67395, [Exception])) {
                $e = $jcaughtN67395
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4([StringMaker]::new().jinit_StringMaker_0().append_1('columns: ').appendint_1($this.getColumns_0()).append_1(' rows: ').appendint_1($this.getRows_0()).append_1(' col: ').appendint_1($i_column).append_1(' row: ').appendint_1($i_row).toString_0(), $this, $commonStrings.GET_INSTANCE, $e)
            return $this.NONE
            } else {
                throw $jcaughtN67395
            }
        }
        return $null
    }
    [object] createInstance_2($i_column, $i_row) {
        $cellPositionCanBeNull = $this.cellPositionArray[$i_column][$i_row]
        if (([JR]::isNull($cellPositionCanBeNull))) {
            $cellPositionCanBeNull = [CellPosition]::new().jinit_CellPosition_4($i_column, $i_row, $this.columns, $this.rows)
            $this.cellPositionArray[$i_column][$i_row] = $cellPositionCanBeNull
        }
        return $cellPositionCanBeNull
        return $null
    }
    [object] getColumns_0() {
        return $this.columns
        return $null
    }
    [object] getRows_0() {
        return $this.rows
        return $null
    }
}


