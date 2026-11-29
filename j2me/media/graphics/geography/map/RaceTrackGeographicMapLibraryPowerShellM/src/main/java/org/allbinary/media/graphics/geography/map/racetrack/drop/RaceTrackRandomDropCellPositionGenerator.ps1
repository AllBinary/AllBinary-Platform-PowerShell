# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack.drop

class RaceTrackRandomDropCellPositionGenerator : RaceTrackDropCellPositionGenerator {
    [object] $myRandomFactory = $null
    [object] $cellsPerRowOrColumn = 0
    [object] $totalCells = 0
    [object] $rowArray = $null
    [object] $columnArray = $null
    [object] $cellWidth = 0
    [object] $cellHeight = 0
    static [object] $SINGLETON = $null

    static RaceTrackRandomDropCellPositionGenerator() {
        [RaceTrackRandomDropCellPositionGenerator]::SINGLETON = [RaceTrackRandomDropCellPositionGenerator]::new().jinit_RaceTrackRandomDropCellPositionGenerator_0()
    }

    [void] initFields_RaceTrackRandomDropCellPositionGenerator() {
        $this.myRandomFactory = [MyRandomFactory]::getInstance_0()
        $this.cellsPerRowOrColumn = 3
        $this.totalCells = [JR]::imul($this.cellsPerRowOrColumn, $this.cellsPerRowOrColumn)
        $this.rowArray = [int[]]@(0, 1, 2, 0, 1, 2, 0, 1, 2)
        $this.columnArray = [int[]]@(0, 0, 0, 1, 1, 1, 2, 2, 2)
    }
    static [object] getInstance_0() {
        return [RaceTrackRandomDropCellPositionGenerator]::SINGLETON
        return $null
    }
    [object] jinit_RaceTrackRandomDropCellPositionGenerator_0() {
        $this.jinit_RaceTrackDropCellPositionGenerator_0()
        $this.initFields_RaceTrackRandomDropCellPositionGenerator()
        return $this
    }
    [void] update_2($allBinaryGameLayerManager, $geographicMapInterface) {
        ([RaceTrackDropCellPositionGenerator]$this).update_2($allBinaryGameLayerManager, $geographicMapInterface)
        $tiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0()
        $this.cellWidth = [JR]::idiv($tiledLayer.getCellWidth_0(), $this.cellsPerRowOrColumn)
        $this.cellHeight = [JR]::idiv($tiledLayer.getCellHeight_0(), $this.cellsPerRowOrColumn)
    }
    [void] drop_2($allBinaryLayerManager, $index) {
        $geographicMapCellPosition = $this.list.get_1($index)
        $point = $geographicMapCellPosition.getPoint_0()
        $randomCell = $this.myRandomFactory.getAbsoluteNextInt_1($this.totalCells)
        $row = $this.rowArray[$randomCell]
        $column = $this.columnArray[$randomCell]
        $x = [JR]::i32($point.getX_0() + ([JR]::imul($row, $this.cellWidth)))
        $y = [JR]::i32($point.getY_0() + ([JR]::imul($column, $this.cellHeight)))
        $pickedUpLayerInterfaceFactory = [DropLayerFactory]::getInstance_0().getRandomInstance_0()
        $tiledLayer = $this.raceTrackGeographicMap.getAllBinaryTiledLayer_0()
        $pickupLayer = [PickupLayerCircularStaticPool]::getInstance_0().getInstanceXYZ_4($pickedUpLayerInterfaceFactory, $x, $y, [JR]::i32($tiledLayer.getZP_0() + 3))
        $pickupLayer.setTiledLayer_1($tiledLayer)
        $allBinaryLayerManager.append_1($pickupLayer)
    }
}


