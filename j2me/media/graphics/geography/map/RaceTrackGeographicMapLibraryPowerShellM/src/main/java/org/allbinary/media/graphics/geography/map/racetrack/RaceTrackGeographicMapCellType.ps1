# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackGeographicMapCellType : GeographicMapCellType {
    [object] $name = $null
    [object] $travelCost = 0

    [void] initFields_RaceTrackGeographicMapCellType() {
    }
    [object] jinit_RaceTrackGeographicMapCellType_4($name_l, $type_l, $travelCost_l, $reset) {
        $this.jinit_GeographicMapCellType_2($type_l, $reset)
        $this.initFields_RaceTrackGeographicMapCellType()
        $this.name = $name_l
        $this.travelCost = $travelCost_l
        return $this
    }
    [object] getTravelCost_0() {
        return $this.travelCost
        return $null
    }
}


