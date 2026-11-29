# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack.drop

class RaceTrackAdjacentDropCellPositionGenerator : RaceTrackDropCellPositionGenerator {
    [object] $layerCoveringCellPositionsUtil = $null
    [object] $groupCommonFactory = $null
    [object] $surroundingCellPositions = $null
    [object] $hashtable = $null
    [object] $geographicMapDirectionUtil = $null
    static [object] $SINGLETON = $null

    static RaceTrackAdjacentDropCellPositionGenerator() {
        [RaceTrackAdjacentDropCellPositionGenerator]::SINGLETON = [RaceTrackAdjacentDropCellPositionGenerator]::new().jinit_RaceTrackAdjacentDropCellPositionGenerator_0()
    }

    [void] initFields_RaceTrackAdjacentDropCellPositionGenerator() {
        $this.layerCoveringCellPositionsUtil = [LayerCoveringCellPositionsUtil]::getInstance_0()
        $this.groupCommonFactory = [GroupCommonFactory]::getInstance_0()
        $this.surroundingCellPositions = [object[]]::new(4)
        $this.hashtable = [StdUtil]::getInstance_0().createHashtable_0()
        $this.geographicMapDirectionUtil = [GeographicMapDirectionUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [RaceTrackAdjacentDropCellPositionGenerator]::SINGLETON
        return $null
    }
    [object] jinit_RaceTrackAdjacentDropCellPositionGenerator_0() {
        $this.jinit_RaceTrackDropCellPositionGenerator_0()
        $this.initFields_RaceTrackAdjacentDropCellPositionGenerator()
        return $this
    }
    [object] getFirstNonRoadAdjacentCellPosition_2($column, $row) {
        $nonRoadGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        $geographicMapCellPositionFactory = $this.raceTrackGeographicMap.getGeographicMapCellPositionFactory_0()
        $this.surroundingCellPositions[0] = $geographicMapCellPositionFactory.getAt_2($column, [JR]::i32($row - 1))
        $this.surroundingCellPositions[1] = $geographicMapCellPositionFactory.getAt_2($column, [JR]::i32($row + 1))
        $this.surroundingCellPositions[2] = $geographicMapCellPositionFactory.getAt_2([JR]::i32($column - 1), $row)
        $this.surroundingCellPositions[3] = $geographicMapCellPositionFactory.getAt_2([JR]::i32($column + 1), $row)
        $baseRaceTrackGeographicMap = $this.raceTrackGeographicMap
        $raceTrackGeographicMapCellTypeFactory_l = $baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory_0()
        $geographicMapCellPosition = $null
        $raceTrackGeographicMapCellType = $null
        $index = $this.surroundingCellPositions.Length
        for (; ((--$index) -ge 0); ) {
            $geographicMapCellPosition = $this.surroundingCellPositions[$index]
            $raceTrackGeographicMapCellType = $this.raceTrackGeographicMap.getCellTypeAt_1($geographicMapCellPosition)
            if ((-not $raceTrackGeographicMapCellTypeFactory_l.isPath_1($raceTrackGeographicMapCellType))) {
                $nonRoadGeographicMapCellPosition = $geographicMapCellPosition
                break
            }
        }
        return $nonRoadGeographicMapCellPosition
        return $null
    }
    [void] update_2($allBinaryGameLayerManager, $geographicMapInterface) {
        $this.hashtable.put_2([AllBinaryGameLayerManager]::ID, $allBinaryGameLayerManager)
        ([RaceTrackDropCellPositionGenerator]$this).update_2($allBinaryGameLayerManager, $geographicMapInterface)
    }
    [void] drop_2($allBinaryLayerManager, $index) {
        $geographicMapCellPosition = $this.list.get_1($index)
        $randomGeographicMapCellPosition = $this.getFirstNonRoadAdjacentCellPosition_2($geographicMapCellPosition.getColumn_0(), $geographicMapCellPosition.getRow_0())
        if (([JR]::isNull($randomGeographicMapCellPosition))) {
            return
        }
        $dropCellPositionHistory = [DropCellPositionHistory]::getInstance_0()
        if ((-not $dropCellPositionHistory.isCellPositionWithDrop_1($geographicMapCellPosition))) {
            $direction = $this.geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition_2($randomGeographicMapCellPosition, $geographicMapCellPosition)
            $objectCanBeNull = $this.hashtable.get_1($this.groupCommonFactory.ID)
            if ((-not [JR]::isNull($objectCanBeNull))) {
            } else {
                $this.hashtable.put_2($this.groupCommonFactory.ID, [BasicGroupFactory]::getInstance_0().NONE_ARRAY)
            }
            $this.hashtable.put_2([DirectionFactory]::getInstance_0().NAME, $direction)
            $point = $randomGeographicMapCellPosition.getPoint_0()
            $x = $point.getX_0()
            $y = $point.getY_0()
            $z = $point.getZ_0()
            $layerInterface = [RaceTrackAdjacentDropLayerFactory]::getInstance_0().getRandomInstance_0().getNextInstance_4($this.hashtable, $x, $y, $z)
            $baseRaceTrackGeographicMap = $this.raceTrackGeographicMap
            $list_l = $this.layerCoveringCellPositionsUtil.getAll_4($baseRaceTrackGeographicMap, $randomGeographicMapCellPosition, $layerInterface, [BasicArrayListD]::new().jinit_BasicArrayListD_0())
            if ($dropCellPositionHistory.anyCellPositionWithDrop_1($list_l)) {
                return
            }
            $geographicMapCellType = $null
            $index2 = $list_l.size_0()
            for (; ((--$index2) -ge 0); ) {
                $geographicMapCellType = $this.raceTrackGeographicMap.getCellTypeAt_1($list_l.get_1($index2))
                if ($this.raceTrackGeographicMapCellTypeFactory.isPath_1($geographicMapCellType)) {
                    return
                }
            }
            $dropCellPositionHistory.addAll_2($list_l, $layerInterface)
            $allBinaryLayerManager.append_1($layerInterface)
        }
    }
}


