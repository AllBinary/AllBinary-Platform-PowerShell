# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

class GeographicMapCellPositionTracking : JObject {
    [object] $currentGeographicMapCellPosition = $null
    [object] $previousGeographicMapCellPosition = $null
    [object] $newGeographicMapCellPosition = $null
    [object] $currentCellType = $null

    [void] initFields_GeographicMapCellPositionTracking() {
        $this.currentGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        $this.previousGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        $this.newGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        $this.currentCellType = [GeographicMapCellType]::NULL_GEOGRAPHIC_MAP_CELL_TYPE
    }
    [object] jinit_GeographicMapCellPositionTracking_0() {
        $this.jinit_JObject_0()
        $this.initFields_GeographicMapCellPositionTracking()
        return $this
    }
    [object] getCurrentOverCellType_1($geographicMap) {
        $geographicMapCellPosition = $this.currentGeographicMapCellPosition
        if ((-not [JR]::eq($geographicMapCellPosition, $this.previousGeographicMapCellPosition))) {
            $this.currentCellType = $geographicMap.getCellTypeAt_1($geographicMapCellPosition)
        }
        return $this.currentCellType
        return $null
    }
    [object] updateStart_2($gameCanvasInterface, $layer) {
        if ((-not [JR]::eq($gameCanvasInterface, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $geographicMapCompositeInterface = $gameCanvasInterface.getLayerManager_0()
            $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
            $this.newGeographicMapCellPosition = $geographicMapInterface.getCellPositionAtXY_2([JR]::i32($layer.getXP_0() + $layer.getHalfWidth_0()), [JR]::i32($layer.getYP_0() + $layer.getHalfHeight_0()))
            if ((-not [JR]::eq($this.newGeographicMapCellPosition, $this.currentGeographicMapCellPosition))) {
                $this.currentGeographicMapCellPosition = $this.newGeographicMapCellPosition
                return $true
            }
        }
        return $false
        return $null
    }
    [object] updateEnd_0() {
        if ((-not [JR]::eq($this.currentGeographicMapCellPosition, $this.previousGeographicMapCellPosition))) {
            $this.previousGeographicMapCellPosition = $this.currentGeographicMapCellPosition
            return $true
        }
        return $false
        return $null
    }
    [object] getPreviousGeographicMapCellPosition_0() {
        return $this.previousGeographicMapCellPosition
        return $null
    }
    [object] getCurrentGeographicMapCellPosition_0() {
        return $this.currentGeographicMapCellPosition
        return $null
    }
}


