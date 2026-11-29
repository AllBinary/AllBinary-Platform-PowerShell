# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

class MultiGeographicMapBehavior : JObject {

    [void] initFields_MultiGeographicMapBehavior() {
    }

    [object] jinit_MultiGeographicMapBehavior_0() {
        $this.jinit_JObject_0()
        $this.initFields_MultiGeographicMapBehavior()
        return $this
    }
    [object] getCellTypeAt_3($geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition) {
        $size = $geographicMapInterfaceArray.Length
        $cellType = [GeographicMapCellType]::NULL_GEOGRAPHIC_MAP_CELL_TYPE
        $index = $size
        for (; ((--$index) -ge 0); ) {
            $cellType = $geographicMapInterfaceArray[$index].getCellTypeAt_1($geographicMapCellPosition)
            $geographicMapCellTypeArray[$index] = $cellType
        }
        return $geographicMapCellTypeArray
        return $null
    }
}


