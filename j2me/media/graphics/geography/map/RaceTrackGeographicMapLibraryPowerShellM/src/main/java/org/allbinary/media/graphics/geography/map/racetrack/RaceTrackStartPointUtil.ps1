# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackStartPointUtil : JObject {

    [void] initFields_RaceTrackStartPointUtil() {
    }

    [object] jinit_RaceTrackStartPointUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_RaceTrackStartPointUtil()
        return $this
    }
    static [object] get_3($geographicMapInterface, $pathFindingInfo, $index) {
        $list = $pathFindingInfo.getStartPathFindingNodeList_0()
        $startPathFindingNode = $list.get_1($index)
        $geographicMapCellPosition = $startPathFindingNode.geographicMapCellPosition
        $point = $geographicMapCellPosition.getPoint_0()
        return [PointFactory]::getInstance_0().createXY_2($point.getX_0(), [JR]::i32($point.getY_0() + $geographicMapInterface.getAllBinaryTiledLayer_0().getHalfCellHeight_0()))
        return $null
    }
}


