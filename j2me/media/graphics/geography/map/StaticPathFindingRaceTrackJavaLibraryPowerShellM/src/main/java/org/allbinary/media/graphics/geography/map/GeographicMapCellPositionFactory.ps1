# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

class GeographicMapCellPositionFactory : GeographicMapCellPositionBaseFactory {
    [object] $logUtil = $null
    static [object] $hashtable = $null

    static GeographicMapCellPositionFactory() {
        [GeographicMapCellPositionFactory]::hashtable = [StdUtil]::getInstance_0().createHashtable_0()
    }

    [void] initFields_GeographicMapCellPositionFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_GeographicMapCellPositionFactory_0() {
        $this.jinit_GeographicMapCellPositionBaseFactory_0()
        $this.initFields_GeographicMapCellPositionFactory()
        return $this
    }
    [object] getInstance_1($geographicMapInterface) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $allBinaryTiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0()
        $geographicMapCellPositionFactoryCanBeNull = [GeographicMapCellPositionFactory]::hashtable.get_1($allBinaryTiledLayer.getDataId_0())
        if (([JR]::isNull($geographicMapCellPositionFactoryCanBeNull))) {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Creating GeographicMapCellPositionFactory for TileLayer: ').appendint_1($allBinaryTiledLayer.getDataId_0().intValue_0()).toString_0(), $this, $commonStrings.GET_INSTANCE)
            $geographicMapCellPositionFactoryCanBeNull = [BasicGeographicMapCellPositionFactory]::new().jinit_BasicGeographicMapCellPositionFactory_1($geographicMapInterface)
            [GeographicMapCellPositionFactory]::hashtable.put_2($allBinaryTiledLayer.getDataId_0(), $geographicMapCellPositionFactoryCanBeNull)
            return $geographicMapCellPositionFactoryCanBeNull
        } else {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Reusing GeographicMapCellPositionFactory for TileLayer: ').appendint_1($allBinaryTiledLayer.getDataId_0().intValue_0()).toString_0(), $this, $commonStrings.GET_INSTANCE)
            return $geographicMapCellPositionFactoryCanBeNull
        }
        return $null
    }
    static [object] getHashtable_0() {
        return [GeographicMapCellPositionFactory]::hashtable
        return $null
    }
}


