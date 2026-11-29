# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

class GeographicMapCellType : JObject {
    [object] $logUtil = $null
    [object] $type = 0
    static [object] $NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = $null
    static [object] $NULL_GEOGRAPHIC_MAP_CELL_TYPE = $null

    static GeographicMapCellType() {
        [GeographicMapCellType]::NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = [object[]]::new(0)
        [GeographicMapCellType]::NULL_GEOGRAPHIC_MAP_CELL_TYPE = [GeographicMapCellType]::new().jinit_GeographicMapCellType_2([JInteger]::MIN_VALUE, 0)
    }

    [void] initFields_GeographicMapCellType() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_GeographicMapCellType_2($type_l, $reset) {
        $this.jinit_JObject_0()
        $this.initFields_GeographicMapCellType()
        $this.type = $type_l
        if (($type_l -ne [JInteger]::MIN_VALUE)) {
            $geographicMapCellTypeFactory = [GeographicMapCellTypeFactory]::getInstance_0()
            $geographicMapCellTypeArray = $geographicMapCellTypeFactory.getGeographicMapCellTypeArray_0()
            if ((([JR]::isNull($geographicMapCellTypeArray[$type_l])) -or ($reset -eq 1))) {
                $geographicMapCellTypeArray[$type_l] = $this
            } else {
                if (($reset -ne [JR]::i32(-1))) {
                    throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
                }
            }
        }
        return $this
    }
    [object] getType_0() {
        return $this.type
        return $null
    }
    [object] toString_0() {
        return [SmallIntegerSingletonFactory]::getInstance_0().getAt_1($this.type).toString_0()
        return $null
    }
}


