# Generated Code Do Not Modify
# package org.allbinary.game.input.form

class VisibleCellPositionsSingleton : JObject {
    static [string] $jinterfaces = ' BuildingEventListenerInterface ScrollMapEventListenerInterface '
    [object] $stationaryVisibleCellPositions = $null
    [object] $visibleCellPositions = $null
    [object] $currentlyVisibleCellPositions = $null
    [object] $ALL_VISIBLE_TILEDLAYER = $null
    [object] $simpleTiledLayer = $null
    [object] $paintSimpleTiledLayer = $null
    [object] $currentIndex = 0
    static [object] $instance = $null

    static VisibleCellPositionsSingleton() {
        [VisibleCellPositionsSingleton]::instance = [VisibleCellPositionsSingleton]::new().jinit_VisibleCellPositionsSingleton_0()
    }

    [void] initFields_VisibleCellPositionsSingleton() {
        $this.stationaryVisibleCellPositions = [NullUtil]::getInstance_0().NULL_SHORT_ARRAY_ARRAY
        $this.visibleCellPositions = [NullUtil]::getInstance_0().NULL_SHORT_ARRAY_ARRAY
        $this.currentlyVisibleCellPositions = [NullUtil]::getInstance_0().NULL_SHORT_ARRAY_ARRAY
        $this.ALL_VISIBLE_TILEDLAYER = [SimpleTiledLayer]::new().jinit_SimpleTiledLayer_4(0, 0, 0, 0)
        $this.simpleTiledLayer = $this.ALL_VISIBLE_TILEDLAYER
        $this.paintSimpleTiledLayer = $this.ALL_VISIBLE_TILEDLAYER
    }
    static [object] getInstance_0() {
        return [VisibleCellPositionsSingleton]::instance
        return $null
    }
    [object] jinit_VisibleCellPositionsSingleton_0() {
        $this.jinit_JObject_0()
        $this.initFields_VisibleCellPositionsSingleton()
        [LocalPlayerBuildingEventHandler]::getInstance_0().addListenerInterface_1($this)
        [ScrollMapEventHandler]::getInstance_0().addListenerInterface_1($this)
        return $this
    }
    [void] init_1($simpleTiledLayer_l) {
        $this.paintSimpleTiledLayer = $this.ALL_VISIBLE_TILEDLAYER
        $this.currentIndex = 0
        $rows = $simpleTiledLayer_l.getRows_0()
        $columns = $simpleTiledLayer_l.getColumns_0()
        $this.stationaryVisibleCellPositions = [JR]::newArray2('int16', $rows, $columns)
        $this.visibleCellPositions = [JR]::newArray2('int16', $rows, $columns)
        $this.currentlyVisibleCellPositions = [JR]::newArray2('int16', $rows, $columns)
        $this.setSimpleTiledLayer_1($simpleTiledLayer_l)
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onBuildingEvent_1($event_) {
        $this.paintSimpleTiledLayer = $this.simpleTiledLayer
    }
    [void] onMoveEvent_1($scrollMapEvent) {
        $this.move_2($scrollMapEvent.getDx_0(), $scrollMapEvent.getDy_0())
    }
    [void] addStationaryCellPositions_1($list) {
        $index = [JR]::i32($list.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $cellPosition = $list.get_1($index)
            $this.stationaryVisibleCellPositions[$cellPosition.getRow_0()][$cellPosition.getColumn_0()]++
        }
    }
    [void] removeStationaryCellPositions_1($list) {
        $index = [JR]::i32($list.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $cellPosition = $list.get_1($index)
            $this.stationaryVisibleCellPositions[$cellPosition.getRow_0()][$cellPosition.getColumn_0()]--
        }
    }
    [void] update_0() {
        if (($this.currentIndex -eq 0)) {
            $temp = $this.currentlyVisibleCellPositions
            $this.currentlyVisibleCellPositions = $this.visibleCellPositions
            $this.visibleCellPositions = $temp
            $index = [JR]::i32($this.visibleCellPositions.Length - 1)
            for (; ($index -ge 0); $index--) {
                $index2 = [JR]::i32($this.visibleCellPositions[0].Length - 1)
                for (; ($index2 -ge 0); $index2--) {
                    $this.visibleCellPositions[$index][$index2] = $this.stationaryVisibleCellPositions[$index][$index2]
                }
            }
        }
        $this.currentIndex++
        if (($this.currentIndex -gt 10)) {
            $this.currentIndex = 0
        }
    }
    [object] shouldProcess_0() {
        if (($this.currentIndex -eq 0)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] addCellPositions_1($list) {
        $index = [JR]::i32($list.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $cellPosition = $list.get_1($index)
            $this.visibleCellPositions[$cellPosition.getRow_0()][$cellPosition.getColumn_0()]++
        }
    }
    [object] isVisible_1($cellPosition) {
        if (($this.visibleCellPositions[$cellPosition.getRow_0()][$cellPosition.getColumn_0()] -gt 0)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] move_2($dx, $dy) {
        $this.getSimpleTiledLayer_0().moveDXY_2($dx, $dy)
    }
    [void] paint_1($graphics) {
        $this.paintSimpleTiledLayer.paint_2($graphics, $this.currentlyVisibleCellPositions)
    }
    [void] setSimpleTiledLayer_1($simpleTiledLayer_l) {
        $this.simpleTiledLayer = $simpleTiledLayer_l
    }
    [object] getSimpleTiledLayer_0() {
        return $this.simpleTiledLayer
        return $null
    }
}


