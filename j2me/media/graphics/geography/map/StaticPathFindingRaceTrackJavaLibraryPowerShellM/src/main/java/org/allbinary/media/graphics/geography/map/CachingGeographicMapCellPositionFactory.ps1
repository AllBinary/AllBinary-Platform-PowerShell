# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

class CachingGeographicMapCellPositionFactory : BasicGeographicMapCellPositionFactory {

    [void] initFields_CachingGeographicMapCellPositionFactory() {
    }
    [object] jinit_CachingGeographicMapCellPositionFactory_1($geographicMapInterface_l) {
        $this.jinit_BasicGeographicMapCellPositionFactory_1($geographicMapInterface_l)
        $this.initFields_CachingGeographicMapCellPositionFactory()
        return $this
    }
    [object] createInstance_4($i_column, $i_row, $width, $height) {
        $hashtable = [GeographicMapCellPositionFactory]::getHashtable_0()
        $cellPositionKey = [CellPosition]::toStringColRow_2($i_column, $i_row)
        $cellPositionCanBeNull = $hashtable.get_1($cellPositionKey)
        if (([JR]::isNull($cellPositionCanBeNull))) {
            $cellPositionCanBeNull = $this.geographicMapCellPositionFactoryInterface.getInstance_7($this.geographicMapInterface, $i_column, $i_row, $this.getColumns_0(), $this.getRows_0(), $width, $height)
            $this.geographicMapCellPositionArray[$i_row][$i_column] = $cellPositionCanBeNull
            $hashtable.put_2($cellPositionKey, $cellPositionCanBeNull)
        }
        return $cellPositionCanBeNull
        return $null
    }
}


