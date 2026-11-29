# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack.drop

class RaceTrackDropCellPositionGenerator : BaseDropCellPositionGenerator {
    [object] $list = $null
    [object] $timeDelayHelper = $null
    [object] $STRAIGHTAWAY = 0
    [object] $raceTrackGeographicMap = $null
    [object] $raceTrackGeographicMapCellTypeFactory = $null
    [object] $basicArrayListUtil = $null

    [void] initFields_RaceTrackDropCellPositionGenerator() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.STRAIGHTAWAY = 4
        $this.raceTrackGeographicMap = [NullRaceTrackGeographicMap]::NULL_RACE_TRACK_GEOGRAPHIC_MAP
        $this.raceTrackGeographicMapCellTypeFactory = [GeographicMapCellTypeFactory]::getInstance_0()
        $this.basicArrayListUtil = [BasicArrayListUtil]::getInstance_0()
    }
    [object] jinit_RaceTrackDropCellPositionGenerator_0() {
        $this.jinit_BaseDropCellPositionGenerator_0()
        $this.initFields_RaceTrackDropCellPositionGenerator()
        $this.timeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(10000)
        return $this
    }
    [void] init_0() {
        $this.list.clear_0()
    }
    [object] isDropAllowedAt_1($geographicMapCellPosition) {
        $raceTrackGeographicMapCellType = $this.raceTrackGeographicMap.getCellTypeAt_1($geographicMapCellPosition)
        $raceTrackGeographicMapCellTypeFactory_l = $this.raceTrackGeographicMapCellTypeFactory
        if ((([JR]::eq($raceTrackGeographicMapCellType, $raceTrackGeographicMapCellTypeFactory_l.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE)) -or ([JR]::eq($raceTrackGeographicMapCellType, $raceTrackGeographicMapCellTypeFactory_l.VERTICAL_STRAIGHT_ROAD_CELL_TYPE)))) {
            return $true
        }
        return $false
        return $null
    }
    [void] update_2($allBinaryGameLayerManager, $geographicMapInterface) {
        $this.init_0()
        $baseRaceTrackGeographicMap = $geographicMapInterface
        $this.raceTrackGeographicMap = $baseRaceTrackGeographicMap
        $this.raceTrackGeographicMapCellTypeFactory = $baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory_0()
        $roadGeographicMapCellHistory = [RaceTrackRoadsGeographicMapCellHistoryFactory]::getInstance_0()
        $trackedList = $roadGeographicMapCellHistory.getTracked_0()
        $geographicMapCellPosition = $null
        $lastIndex = [JR]::i32($trackedList.size_0() - 1)
        $total = 0
        $ahead = 0
        $index = $lastIndex
        for (; ($index -gt 0); $index--) {
            $geographicMapCellPosition = $trackedList.get_1($index)
            $total = 0
            $ahead = $index
            while ($this.isDropAllowedAt_1($trackedList.get_1($ahead))) {
                $total++
                if (($total -gt $this.STRAIGHTAWAY)) {
                    $this.list.add_1($geographicMapCellPosition)
                    break
                }
                $ahead++
                if (($ahead -gt $lastIndex)) {
                    break
                }
            }
        }
        $size = $this.list.size_0()
        $index = [JR]::i32($size - 1)
        for (; ($index -ge 0); $index--) {
            $this.drop_2($allBinaryGameLayerManager, $index)
        }
    }
    [void] processTick_1($allBinaryLayerManager) {
        if ($this.timeDelayHelper.isTime_1([GameTickTimeDelayHelperFactory]::getInstance_0().startTime)) {
            $index = $this.basicArrayListUtil.getRandomIndex_1($this.list)
            $this.drop_2($allBinaryLayerManager, $index)
        }
    }
    [void] drop_2($allBinaryLayerManager, $index) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1([CommonStrings]::getInstance_0().NOT_IMPLEMENTED))
    }
}


