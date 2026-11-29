# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

class BaseRaceTrackGeographicMap : BasicGeographicMap {
    static [string] $jinterfaces = ' RaceTrackGeographicMapInterface '
    [object] $logUtil = $null
    [object] $raceTrackInfo = $null
    [object] $raceTrackData = $null
    [object] $miniGeographicMap = $null

    [void] initFields_BaseRaceTrackGeographicMap() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BaseRaceTrackGeographicMap_7($raceTrackInfo_l, $raceTrackData_l, $tiledLayer_l, $miniGeographicMap_l, $geographicMapCellPositionFactoryInterface_l, $geographicMapCellPositionBaseFactory, $geographicMapCellTypeFactory_l) {
        $this.jinit_BasicGeographicMap_9($raceTrackInfo_l.getId_0(), $raceTrackInfo_l.getName_0(), $raceTrackData_l.getCellTypeIdToGeographicMapCellTypeArray_0(), $tiledLayer_l, $raceTrackInfo_l.getForegroundBasicColor_0(), $raceTrackInfo_l.getBackgroundBasicColor_0(), $geographicMapCellPositionFactoryInterface_l, $geographicMapCellPositionBaseFactory, $geographicMapCellTypeFactory_l)
        $this.initFields_BaseRaceTrackGeographicMap()
        $this.raceTrackInfo = $raceTrackInfo_l
        $this.raceTrackData = $raceTrackData_l
        $this.miniGeographicMap = $miniGeographicMap_l
        $miniTiledLayer = $this.miniGeographicMap.getAllBinaryTiledLayer_0()
        if (($miniTiledLayer.getColumns_0() -ne $this.getGeographicMapCellPositionFactory_0().getColumns_0())) {
            $error_ = [StringMaker]::new().jinit_StringMaker_0().append_1('RaceTrackMap has incorrect Mini Map columns: ').appendint_1($miniTiledLayer.getColumns_0()).append_1(' != ').appendint_1($this.getGeographicMapCellPositionFactory_0().getColumns_0()).toString_0()
            $commonStrings_l = [CommonStrings]::getInstance_0()
            $this.logUtil.putF_3($commonStrings_l.EXCEPTION, $this, $commonStrings_l.CONSTRUCTOR)
            throw [JR]::throwable([Exception]::new().jinit_Exception_1($error_))
        }
        if (($miniTiledLayer.getRows_0() -ne $this.getGeographicMapCellPositionFactory_0().getRows_0())) {
            $error_ = 'RaceTrackMap has incorrect Mini Map rows'
            $commonStrings_l = [CommonStrings]::getInstance_0()
            $this.logUtil.putF_3($commonStrings_l.EXCEPTION, $this, $commonStrings_l.CONSTRUCTOR)
            throw [JR]::throwable([Exception]::new().jinit_Exception_1($error_))
        }
        return $this
    }
    [object] getRaceTrackInfo_0() {
        return $this.raceTrackInfo
        return $null
    }
    [void] setRaceTrackInfo_1($aRaceTrackInfo) {
        $this.raceTrackInfo = $aRaceTrackInfo
    }
    [void] setMiniBasicGeographicMap_1($miniBasicGeographicMap) {
        $this.miniGeographicMap = $miniBasicGeographicMap
    }
    [object] getMiniBasicGeographicMap_0() {
        return $this.miniGeographicMap
        return $null
    }
    [object] getRaceTrackData_0() {
        return $this.raceTrackData
        return $null
    }
    [void] setRaceTrackData_1($raceTrackData_l) {
        $this.raceTrackData = $raceTrackData_l
    }
    [object] getId_0() {
        return ([BasicGeographicMap]$this).getId_0()
        return $null
    }
    [object] getName_0() {
        return ([BasicGeographicMap]$this).getName_0()
        return $null
    }
    [void] reset_0() {
        ([BasicGeographicMap]$this).reset_0()
    }
    [object] getAllBinaryTiledLayer_0() {
        return ([BasicGeographicMap]$this).getAllBinaryTiledLayer_0()
        return $null
    }
    [object] getCellTypeFromMapCellTypeInt_1($cellTypeId) {
        return ([BasicGeographicMap]$this).getCellTypeFromMapCellTypeInt_1($cellTypeId)
        return $null
    }
    [object] getCellTypeAt_1($cellPosition) {
        return ([BasicGeographicMap]$this).getCellTypeAt_1($cellPosition)
        return $null
    }
    [object] getForegroundBasicColor_0() {
        return ([BasicGeographicMap]$this).getForegroundBasicColor_0()
        return $null
    }
    [object] getBackgroundBasicColor_0() {
        return ([BasicGeographicMap]$this).getBackgroundBasicColor_0()
        return $null
    }
}


