# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.event

class GeographicMapCellPositionEventUtil : JObject {
    [object] $geographicMapCellPositionEvent = $null
    [object] $geographicMapCellPositionEventHandler = $null

    [void] initFields_GeographicMapCellPositionEventUtil() {
        $this.geographicMapCellPositionEventHandler = [GeographicMapCellPositionEventHandler]::getInstance_0()
    }
    [object] jinit_GeographicMapCellPositionEventUtil_1($anyType) {
        $this.jinit_JObject_0()
        $this.initFields_GeographicMapCellPositionEventUtil()
        $this.geographicMapCellPositionEvent = [GeographicMapCellPositionEvent]::new().jinit_GeographicMapCellPositionEvent_2($anyType, [CellPositionFactory]::getInstance_0().NONE)
        return $this
    }
    [void] update_1($geographicMapCellPositionTracking) {
        $this.geographicMapCellPositionEvent.setGeographicMapCellPosition_1($geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition_0())
        $this.geographicMapCellPositionEventHandler.fireEvent_1($this.geographicMapCellPositionEvent)
    }
    [void] remove_1($geographicMapCellPositionTracking) {
        $this.geographicMapCellPositionEvent.setGeographicMapCellPosition_1($geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition_0())
        $this.geographicMapCellPositionEventHandler.fireRemoveEvent_1($this.geographicMapCellPositionEvent)
    }
}


