# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.topview

class BasicTopViewGeographicMapCellTypeFactory : GeographicMapCellTypeFactory {
    [object] $BLOCK_CELL_TYPE = $null
    [object] $OFF_MAP_CELL_TYPE = $null
    [object] $FLOOR_CELL_TYPE = $null
    [object] $DOOR_CELL_TYPE = $null
    [object] $STAIRS_UP_CELL_TYPE = $null
    [object] $STAIRS_DOWN_CELL_TYPE = $null
    [object] $OTHER_CELL_TYPE = $null
    [object] $maxTileId = 0

    [void] initFields_BasicTopViewGeographicMapCellTypeFactory() {
    }
    [object] jinit_BasicTopViewGeographicMapCellTypeFactory_2($tileTypeToTileIdsMap, $maxTileId_l) {
        $this.jinit_GeographicMapCellTypeFactory_0()
        $this.initFields_BasicTopViewGeographicMapCellTypeFactory()
        $commonStrings = [CommonStrings]::getInstance_0()
        $this.logUtil.putF_3($commonStrings.START, $this, $commonStrings.CONSTRUCTOR)
        $this.maxTileId = $maxTileId_l
        $basicTopViewGeographicMapStrings = [BasicTopViewGeographicMapStrings]::getInstance_0()
        $geographicMapCellTypeFactory = [GeographicMapCellTypeFactory]::getInstance_0()
        $geographicMapCellTypeArray_l = $geographicMapCellTypeFactory.getGeographicMapCellTypeArray_0()
        $type = 0
        if (([JR]::isNull($geographicMapCellTypeArray_l[$type]))) {
            [RaceTrackGeographicMapCellType]::new().jinit_RaceTrackGeographicMapCellType_4([CommonStrings]::getInstance_0().UNKNOWN, $type, 999, 0)
        } else {
        }
        $BLOCK_CELL_TYPE_l = [BasicTopViewGeographicMapCellType]::createType_3($basicTopViewGeographicMapStrings.DEFAULT, 1, 1)
        $OFF_MAP_CELL_TYPE_l = $BLOCK_CELL_TYPE_l
        $FLOOR_CELL_TYPE_l = $BLOCK_CELL_TYPE_l
        $DOOR_CELL_TYPE_l = $BLOCK_CELL_TYPE_l
        $STAIRS_UP_CELL_TYPE_l = $BLOCK_CELL_TYPE_l
        $STAIRS_DOWN_CELL_TYPE_l = $BLOCK_CELL_TYPE_l
        $OTHER_CELL_TYPE_l = $BLOCK_CELL_TYPE_l
        $keyArray = [HashtableUtil]::getInstance_0().getKeysAsArray_1($tileTypeToTileIdsMap)
        $size = $keyArray.Length
        $idsWithTypeList = $null
        $key = $null
        $basicPlatormGeographicMapCellType = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $key = $keyArray[$index]
            $idsWithTypeList = $tileTypeToTileIdsMap.get_1($key)
            if ($key.equals_1($basicTopViewGeographicMapStrings.WALL)) {
                $basicPlatormGeographicMapCellType = [BasicTopViewGeographicMapCellType]::new().jinit_BasicTopViewGeographicMapCellType_3($basicTopViewGeographicMapStrings.WALL, $idsWithTypeList, 1000)
                $BLOCK_CELL_TYPE_l = $basicPlatormGeographicMapCellType
            } elseif ($key.equals_1($basicTopViewGeographicMapStrings.OFF_MAP)) {
                $basicPlatormGeographicMapCellType = [BasicTopViewGeographicMapCellType]::new().jinit_BasicTopViewGeographicMapCellType_3($basicTopViewGeographicMapStrings.OFF_MAP, $idsWithTypeList, 1001)
                $OFF_MAP_CELL_TYPE_l = $basicPlatormGeographicMapCellType
            } elseif ($key.equals_1($basicTopViewGeographicMapStrings.FLOOR)) {
                $basicPlatormGeographicMapCellType = [BasicTopViewGeographicMapCellType]::new().jinit_BasicTopViewGeographicMapCellType_3($basicTopViewGeographicMapStrings.FLOOR, $idsWithTypeList, 1)
                $FLOOR_CELL_TYPE_l = $basicPlatormGeographicMapCellType
            } elseif ($key.equals_1($basicTopViewGeographicMapStrings.DOOR)) {
                $basicPlatormGeographicMapCellType = [BasicTopViewGeographicMapCellType]::new().jinit_BasicTopViewGeographicMapCellType_3($basicTopViewGeographicMapStrings.DOOR, $idsWithTypeList, 1)
                $DOOR_CELL_TYPE_l = $basicPlatormGeographicMapCellType
            } elseif ($key.equals_1($basicTopViewGeographicMapStrings.STAIRS_UP)) {
                $basicPlatormGeographicMapCellType = [BasicTopViewGeographicMapCellType]::new().jinit_BasicTopViewGeographicMapCellType_3($basicTopViewGeographicMapStrings.STAIRS_UP, $idsWithTypeList, 1)
                $STAIRS_UP_CELL_TYPE_l = $basicPlatormGeographicMapCellType
            } elseif ($key.equals_1($basicTopViewGeographicMapStrings.STAIRS_DOWN)) {
                $basicPlatormGeographicMapCellType = [BasicTopViewGeographicMapCellType]::new().jinit_BasicTopViewGeographicMapCellType_3($basicTopViewGeographicMapStrings.STAIRS_DOWN, $idsWithTypeList, 1)
                $STAIRS_DOWN_CELL_TYPE_l = $basicPlatormGeographicMapCellType
            } elseif ($key.equals_1($basicTopViewGeographicMapStrings.OTHER)) {
                $basicPlatormGeographicMapCellType = [BasicTopViewGeographicMapCellType]::new().jinit_BasicTopViewGeographicMapCellType_3($basicTopViewGeographicMapStrings.OTHER, $idsWithTypeList, 1)
                $OTHER_CELL_TYPE_l = $basicPlatormGeographicMapCellType
            }
        }
        $this.BLOCK_CELL_TYPE = $BLOCK_CELL_TYPE_l
        $this.OFF_MAP_CELL_TYPE = $OFF_MAP_CELL_TYPE_l
        $this.FLOOR_CELL_TYPE = $FLOOR_CELL_TYPE_l
        $this.DOOR_CELL_TYPE = $DOOR_CELL_TYPE_l
        $this.STAIRS_UP_CELL_TYPE = $STAIRS_UP_CELL_TYPE_l
        $this.STAIRS_DOWN_CELL_TYPE = $STAIRS_DOWN_CELL_TYPE_l
        $this.OTHER_CELL_TYPE = $OTHER_CELL_TYPE_l
        $type = [JR]::i32($this.maxTileId - 1)
        if (([JR]::isNull($geographicMapCellTypeArray_l[$type]))) {
            [RaceTrackGeographicMapCellType]::new().jinit_RaceTrackGeographicMapCellType_4($commonStrings.START, $type, 1, 0)
        } else {
        }
        $type = [JR]::i32($this.maxTileId - 2)
        if (([JR]::isNull($geographicMapCellTypeArray_l[$type]))) {
            [RaceTrackGeographicMapCellType]::new().jinit_RaceTrackGeographicMapCellType_4($commonStrings.START, $type, 1, 0)
        } else {
        }
        return $this
    }
    [object] getStartType_0() {
        return [JR]::i32($this.maxTileId - 1)
        return $null
    }
    [object] getEndType_0() {
        return [JR]::i32($this.maxTileId - 2)
        return $null
    }
    [object] getEmptyType_0() {
        return $this.FLOOR_CELL_TYPE.getTypes_0()[0]
        return $null
    }
    [object] isPath_1($cellType) {
        if ($this.FLOOR_CELL_TYPE.isType_1($cellType)) {
            return $true
        }
        return $false
        return $null
    }
    [object] toString_0() {
        return [StringMaker]::new().jinit_StringMaker_0().append_1('key: WALL/BLOCK_CELL_TYPE: ').append_1($this.BLOCK_CELL_TYPE.toString_0()).append_1('key: FLOOR_CELL_TYPE: ').append_1($this.FLOOR_CELL_TYPE.toString_0()).append_1('key: OTHER_CELL_TYPE: ').append_1($this.OTHER_CELL_TYPE.toString_0()).append_1('key: OFF_MAP_CELL_TYPE: ').append_1($this.OFF_MAP_CELL_TYPE.toString_0()).append_1('key: DOOR_CELL_TYPE: ').append_1($this.DOOR_CELL_TYPE.toString_0()).append_1('key: STAIRS_DOWN_CELL_TYPE: ').append_1($this.STAIRS_DOWN_CELL_TYPE.toString_0()).append_1('key: STAIRS_UP_CELL_TYPE: ').append_1($this.STAIRS_UP_CELL_TYPE.toString_0()).toString_0()
        return $null
    }
}


