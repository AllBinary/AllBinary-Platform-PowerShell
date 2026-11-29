# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.platform

class BasicPlatormGeographicMapCellTypeFactory : GeographicMapCellTypeFactory {
    [object] $enumerationUtil = $null
    [object] $BLOCK_CELL_TYPE = $null
    [object] $JUMP_THRU_CELL_TYPE = $null
    [object] $LADDER_CELL_TYPE = $null
    [object] $maxTileId = 0

    [void] initFields_BasicPlatormGeographicMapCellTypeFactory() {
        $this.enumerationUtil = [EnumerationUtil]::getInstance_0()
    }
    [object] jinit_BasicPlatormGeographicMapCellTypeFactory_2($tileTypeToTileIdsMap, $maxTileId_l) {
        $this.jinit_GeographicMapCellTypeFactory_0()
        $this.initFields_BasicPlatormGeographicMapCellTypeFactory()
        $commonStrings = [CommonStrings]::getInstance_0()
        $this.logUtil.putF_3($commonStrings.START, $this, $commonStrings.INIT)
        $this.maxTileId = $maxTileId_l
        [GeographicMapCellType]::new().jinit_GeographicMapCellType_2(0, 0)
        $BLOCK_CELL_TYPE_l = [BasicPlatormGeographicMapCellType]::createType_1(1)
        $JUMP_THRU_CELL_TYPE_l = $BLOCK_CELL_TYPE_l
        $LADDER_CELL_TYPE_l = $BLOCK_CELL_TYPE_l
        $PLATFORM = 'Platform'
        $JUMP_TRHU = 'JumpThru'
        $LADDER = 'Ladder'
        $enumeration = $tileTypeToTileIdsMap.keys_0()
        $idsWithTypeList = $null
        $key = $null
        $basicPlatormGeographicMapCellType = $null
        while ($this.enumerationUtil.hasMoreElements_1($enumeration)) {
            $key = $this.enumerationUtil.nextElement_1($enumeration)
            $this.logUtil.putF_3($key, $this, $commonStrings.INIT)
            $idsWithTypeList = $tileTypeToTileIdsMap.get_1($key)
            $basicPlatormGeographicMapCellType = [BasicPlatormGeographicMapCellType]::new().jinit_BasicPlatormGeographicMapCellType_1($idsWithTypeList)
            if ($key.equals_1($PLATFORM)) {
                $BLOCK_CELL_TYPE_l = $basicPlatormGeographicMapCellType
            }
            if ($key.equals_1($JUMP_TRHU)) {
                $JUMP_THRU_CELL_TYPE_l = $basicPlatormGeographicMapCellType
            }
            if ($key.equals_1($LADDER)) {
                $LADDER_CELL_TYPE_l = $basicPlatormGeographicMapCellType
            }
        }
        $this.BLOCK_CELL_TYPE = $BLOCK_CELL_TYPE_l
        $this.JUMP_THRU_CELL_TYPE = $JUMP_THRU_CELL_TYPE_l
        $this.LADDER_CELL_TYPE = $LADDER_CELL_TYPE_l
        [GeographicMapCellType]::new().jinit_GeographicMapCellType_2([JR]::i32($this.maxTileId - 1), 0)
        [GeographicMapCellType]::new().jinit_GeographicMapCellType_2([JR]::i32($this.maxTileId - 2), 0)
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
        return 0
        return $null
    }
    [object] isPath_1($cellType) {
        if (($cellType.getType_0() -eq 0)) {
            return $true
        }
        return $false
        return $null
    }
}


