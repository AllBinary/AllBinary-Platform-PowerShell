# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview

class NonPlayerTopViewCharacterBehavior : TopViewCharacterBehavior {
    [object] $geographicMapBehavior = $null
    [object] $CLIFF = $null

    [void] initFields_NonPlayerTopViewCharacterBehavior() {
        $this.geographicMapBehavior = [MultiGeographicMapBehavior]::new().jinit_MultiGeographicMapBehavior_0()
        $this.CLIFF = [BasicTerrainInfo]::new().jinit_BasicTerrainInfo_1([AngleFactory]::getInstance_0().DOWN)
    }

    [object] jinit_NonPlayerTopViewCharacterBehavior_0() {
        $this.jinit_TopViewCharacterBehavior_0()
        $this.initFields_NonPlayerTopViewCharacterBehavior()
        return $this
    }
    [void] terrainEvent_7($layer, $direction, $x, $y, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition) {
        $maxColumns = $geographicMapInterfaceArray[0].getAllBinaryTiledLayer_0().getColumns_0()
        if ((($geographicMapCellPosition.getColumn_0() -gt 0) -and ($geographicMapCellPosition.getColumn_0() -lt $maxColumns))) {
            $nextTerrainGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
            $geographicMapCellPositionFactory = $geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory_0()
            if (([JR]::eq($direction, [DirectionFactory]::getInstance_0().LEFT))) {
                $nextTerrainGeographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2([JR]::i32($geographicMapCellPosition.getColumn_0() - 1), $geographicMapCellPosition.getRow_0())
            } elseif (([JR]::eq($direction, [DirectionFactory]::getInstance_0().RIGHT))) {
                $nextTerrainGeographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2([JR]::i32($geographicMapCellPosition.getColumn_0() + 1), $geographicMapCellPosition.getRow_0())
            }
            $this.geographicMapBehavior.getCellTypeAt_3($geographicMapInterfaceArray, $geographicMapCellTypeArray, $nextTerrainGeographicMapCellPosition)
            $hasSolidBlock = $this.hasSolidBlock_2($geographicMapInterfaceArray, $geographicMapCellTypeArray)
            if ((-not $hasSolidBlock)) {
                $terrainEvent = [TerrainEventCircularStaticPool]::getInstance_0().getNext_1($this.CLIFF)
                [TerrainEventHandler]::getInstance_1($layer).fireEvent_1($terrainEvent)
            }
        }
    }
    [void] terrainMove_4($layer, $geographicMapInterfaceArray, $x, $y) {
        $layer.moveDXY_2($x, $y)
    }
}


