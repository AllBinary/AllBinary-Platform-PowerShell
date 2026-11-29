# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

class BasicGeographicMapCellPositionFactory : JObject {
    [object] $logUtil = $null
    [object] $geographicMapCellPositionArray = $null
    [object] $geographicMapInterface = $null
    [object] $geographicMapCellPositionFactoryInterface = $null
    [object] $columns = 0
    [object] $rows = 0
    [object] $tiledLayer = $null

    [void] initFields_BasicGeographicMapCellPositionFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BasicGeographicMapCellPositionFactory_1($geographicMapInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicGeographicMapCellPositionFactory()
        $this.geographicMapInterface = $geographicMapInterface_l
        $this.geographicMapCellPositionFactoryInterface = $this.geographicMapInterface.getGeographicMapCellPositionFactoryInterface_0()
        $this.tiledLayer = $this.geographicMapInterface.getAllBinaryTiledLayer_0()
        $this.columns = $this.tiledLayer.getColumns_0()
        $this.rows = $this.tiledLayer.getRows_0()
        $this.geographicMapCellPositionArray = [JR]::newArray2('object', $this.rows, $this.columns)
        $this.init_0()
        return $this
    }
    [void] init_0() {
        $tiledLayer_l = $this.tiledLayer
        $columns_l = $this.getColumns_0()
        $rows_l = $this.getRows_0()
        $width = $tiledLayer_l.getCellWidth_0()
        $height = $tiledLayer_l.getCellHeight_0()
        $column = 0
        for (; ($column -lt $columns_l); $column++) {
            $row = 0
            for (; ($row -lt $rows_l); $row++) {
                $this.createInstance_4($column, $row, $width, $height)
            }
        }
    }
    [void] visit_1($geographicMapCelPositionFactoryInitVisitorInterface) {
        $tiledLayer_l = $this.tiledLayer
        $columns_l = $this.getColumns_0()
        $rows_l = $this.getRows_0()
        try {
            $cellPosition = $null
            $column = 0
            for (; ($column -lt $columns_l); $column++) {
                $row = 0
                for (; ($row -lt $rows_l); $row++) {
                    $cellPosition = $this.getAt_2($column, $row)
                    $geographicMapCelPositionFactoryInitVisitorInterface.visit_2($tiledLayer_l, $cellPosition)
                }
            }
        } catch {
            $jcaughtN70935 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70935, [Exception])) {
                $e = $jcaughtN70935
            $commonSeps = [CommonSeps]::getInstance_0()
            $this.logUtil.put_4([StringMaker]::new().jinit_StringMaker_0().append_1($commonSeps.BRACKET_OPEN).appendint_1($rows_l).append_1($commonSeps.BRACKET_CLOSE).append_1($commonSeps.BRACKET_OPEN).appendint_1($columns_l).append_1($commonSeps.BRACKET_CLOSE).toString_0(), $this, 'visit', $e)
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70935
            }
        }
    }
    [object] getAt_2($i_column, $i_row) {
        return $this.geographicMapCellPositionArray[$i_row][$i_column]
        return $null
    }
    [object] getInstance_1($anotherMapGeographicMapCellPosition) {
        return $this.getAt_2($anotherMapGeographicMapCellPosition.getColumn_0(), $anotherMapGeographicMapCellPosition.getRow_0())
        return $null
    }
    [object] createInstance_4($i_column, $i_row, $width, $height) {
        $cellPositionCanBeNull = $this.geographicMapCellPositionArray[$i_row][$i_column]
        if (([JR]::isNull($cellPositionCanBeNull))) {
            $cellPositionCanBeNull = $this.geographicMapCellPositionFactoryInterface.getInstance_7($this.geographicMapInterface, $i_column, $i_row, $this.columns, $this.rows, $width, $height)
            $this.geographicMapCellPositionArray[$i_row][$i_column] = $cellPositionCanBeNull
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


