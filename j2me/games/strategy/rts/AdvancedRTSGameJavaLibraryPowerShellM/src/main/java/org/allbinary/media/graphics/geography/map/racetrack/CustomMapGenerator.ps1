# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

class CustomMapGenerator : CustomMapGeneratorBase {
    [object] $customMapArray = $null
    [object] $raceTrackGeographicMap = $null
    [object] $geographicMapCellTypeFactory = $null
    [object] $dropCellPositionHistory = $null

    [void] initFields_CustomMapGenerator() {
        $this.dropCellPositionHistory = [DropCellPositionHistory]::getInstance_0()
    }
    [object] jinit_CustomMapGenerator_1($raceTrackGeographicMap_l) {
        $this.jinit_CustomMapGeneratorBase_0()
        $this.initFields_CustomMapGenerator()
        $this.raceTrackGeographicMap = $raceTrackGeographicMap_l
        $this.geographicMapCellTypeFactory = $this.raceTrackGeographicMap.getGeographicMapCellTypeFactory_0()
        $mapArray = $raceTrackGeographicMap_l.getRaceTrackData_0().getMapArray_0()
        $size2 = $mapArray[0].Length
        $this.customMapArray = [JR]::newArray2('int', $mapArray.Length, $size2)
        if ((($mapArray.Length -ne $this.customMapArray.Length) -or ($mapArray[0].Length -ne $this.customMapArray[0].Length))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Array Incorrect'))
        }
        return $this
    }
    [void] copyMapIntoCustomMap_0() {
        $mapArray = $this.raceTrackGeographicMap.getRaceTrackData_0().getMapArray_0()
        $startIndex2 = [JR]::i32($mapArray[0].Length - 1)
        $index = [JR]::i32($mapArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            $index2 = $startIndex2
            for (; ($index2 -ge 0); $index2--) {
                $this.customMapArray[$index][$index2] = $this.getCustomType_3($index2, $index, $mapArray[$index][$index2])
            }
        }
    }
    [object] getCustomType_3($column, $row, $currentType) {
        $emptyType = $this.geographicMapCellTypeFactory.getEmptyType_0()
        $geographicMapCellPositionFactory = $this.raceTrackGeographicMap.getGeographicMapCellPositionFactory_0()
        $cellPosition = $geographicMapCellPositionFactory.getAt_2($column, $row)
        if ($this.dropCellPositionHistory.isCellPositionWithDrop_1($cellPosition)) {
            $layer = $this.dropCellPositionHistory.getLayerInterface_1($cellPosition)
            if (([JR]::eq($layer, [AllBinaryLayer]::NULL_ALLBINARY_LAYER))) {
                return $emptyType
            }
            $rtsLayer = $layer
            if ((-not (($rtsLayer.getType_0() -eq [WaypointLayer]::getStaticType_0())))) {
                return $emptyType
            }
        }
        return $currentType
        return $null
    }
    [object] getCustomMapArray_0() {
        return $this.customMapArray
        return $null
    }
}


