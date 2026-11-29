# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

class WaypointCellPositionHistory : JObject {
    [object] $positionList = $null
    [object] $layerList = $null
    static [object] $SINGLETON = $null

    static WaypointCellPositionHistory() {
        [WaypointCellPositionHistory]::SINGLETON = [WaypointCellPositionHistory]::new().jinit_WaypointCellPositionHistory_0()
    }

    [void] initFields_WaypointCellPositionHistory() {
        $this.positionList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.layerList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [object] jinit_WaypointCellPositionHistory_0() {
        $this.jinit_JObject_0()
        $this.initFields_WaypointCellPositionHistory()
        return $this
    }
    static [object] getInstance_0() {
        return [WaypointCellPositionHistory]::SINGLETON
        return $null
    }
    [void] add_2($cellPosition, $layerInterface) {
        $this.positionList.add_1($cellPosition)
        $this.layerList.add_1($layerInterface)
    }
    [void] addList_2($list, $layerInterface) {
        $index = [JR]::i32($list.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $this.add_2($list.get_1($index), $layerInterface)
        }
    }
    [void] remove_1($cellPosition) {
        $index = $this.positionList.indexOf_1($cellPosition)
        if (($index -ge 0)) {
            $this.positionList.removeAt_1($index)
            $this.layerList.removeAt_1($index)
        }
    }
    [void] removeLayer_1($layerInterface) {
        $index = 0
        while (($index -ne [JR]::i32(-1))) {
            $index = $this.layerList.indexOf_1($layerInterface)
            if (($index -ge 0)) {
                $this.positionList.removeAt_1($index)
                $this.layerList.removeAt_1($index)
            }
        }
    }
    [void] clear_0() {
        $this.positionList.clear_0()
        $this.layerList.clear_0()
    }
    [object] isCellPositionWithDrop_1($cellPosition) {
        return $this.positionList.contains_1($cellPosition)
        return $null
    }
    [object] anyCellPositionWithDrop_1($list) {
        $index = [JR]::i32($list.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            if ($this.isCellPositionWithDrop_1($list.get_1($index))) {
                return $true
            }
        }
        return $false
        return $null
    }
    [object] getLayerInterface_1($cellPosition) {
        $index = $this.positionList.indexOf_1($cellPosition)
        if (($index -ge 0)) {
            return $this.layerList.get_1($index)
        } else {
            return [AllBinaryLayer]::NULL_ALLBINARY_LAYER
        }
        return $null
    }
}


