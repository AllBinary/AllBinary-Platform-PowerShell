# Generated Code Do Not Modify
# package org.allbinary.game.layer

class FakeLayerManager : AllBinaryGameLayerManager {
    static [string] $jinterfaces = ' GeographicMapCompositeInterface '
    [object] $geographicMapInterfaceArray = $null
    [object] $cachedGeographicMapCellTypes = $null

    [void] initFields_FakeLayerManager() {
        $this.geographicMapInterfaceArray = [BasicGeographicMap]::NULL_BASIC_GEOGRAPHIC_MAP_ARRAY
        $this.cachedGeographicMapCellTypes = [GeographicMapCellType]::NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY
    }
    [object] jinit_FakeLayerManager_1($gameInfo_l) {
        $this.jinit_AllBinaryGameLayerManager_3([BasicColorFactory]::getInstance_0().BLACK, [BasicColorFactory]::getInstance_0().WHITE, $gameInfo_l)
        $this.initFields_FakeLayerManager()
        return $this
    }
    [object] getGeographicMapInterface_0() {
        return $this.geographicMapInterfaceArray
        return $null
    }
    [void] setGeographicMapInterface_1($geographicMapInterfaceArray_l) {
        $this.geographicMapInterfaceArray = $geographicMapInterfaceArray_l
        $this.cachedGeographicMapCellTypes = [object[]]::new($this.geographicMapInterfaceArray.Length)
    }
    [object] geographicMapCellTypeArray_0() {
        return $this.cachedGeographicMapCellTypes
        return $null
    }
}


