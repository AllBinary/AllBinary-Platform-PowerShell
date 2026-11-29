# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackGeographicMap : BaseRaceTrackGeographicMap {
    [object] $customMapGenerator = $null

    [void] initFields_RaceTrackGeographicMap() {
    }
    [object] jinit_RaceTrackGeographicMap_7($raceTrackInfo_l, $raceTrackData_l, $tiledLayerFactoryInterface, $geographicMapCellPositionFactoryInterface_l, $geographicMapCellPositionBaseFactory, $geographicMapCellTypeFactory_l, $customMapGeneratorBaseFactory) {
        $this.jinit_BaseRaceTrackGeographicMap_7($raceTrackInfo_l, $raceTrackData_l, $tiledLayerFactoryInterface.getInstance_2($raceTrackInfo_l, $raceTrackData_l), [BasicGeographicMapFactory]::new().jinit_BasicGeographicMapFactory_0().getInstance_5($raceTrackInfo_l, $raceTrackData_l, $tiledLayerFactoryInterface, $geographicMapCellPositionFactoryInterface_l, $geographicMapCellTypeFactory_l), $geographicMapCellPositionFactoryInterface_l, $geographicMapCellPositionBaseFactory, $geographicMapCellTypeFactory_l)
        $this.initFields_RaceTrackGeographicMap()
        $this.customMapGenerator = $customMapGeneratorBaseFactory.create_1($this)
        return $this
    }
    [object] getCustomMapGenerator_0() {
        return $this.customMapGenerator
        return $null
    }
    [object] isValid_1($geographicMapCellPosition) {
        $customMapArray = $this.customMapGenerator.getCustomMapArray_0()
        if (($geographicMapCellPosition.getColumn_0() -ge $customMapArray[0].Length)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Column: ')
            $stringBuffer.appendint_1($geographicMapCellPosition.getColumn_0())
            $stringBuffer.append_1(' not in: ')
            $stringBuffer.appendint_1($customMapArray[0].Length)
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.IS_VALID)
            if (($geographicMapCellPosition.getColumn_0() -eq $customMapArray[0].Length)) {
                return $true
            } else {
                return $false
            }
        } elseif (($geographicMapCellPosition.getRow_0() -gt $customMapArray.Length)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Row: ')
            $stringBuffer.appendint_1($geographicMapCellPosition.getRow_0())
            $stringBuffer.append_1(' not in: ')
            $stringBuffer.appendint_1($customMapArray.Length)
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.IS_VALID)
            if (($geographicMapCellPosition.getRow_0() -eq $customMapArray.Length)) {
                return $true
            } else {
                return $false
            }
        }
        return $true
        return $null
    }
}


