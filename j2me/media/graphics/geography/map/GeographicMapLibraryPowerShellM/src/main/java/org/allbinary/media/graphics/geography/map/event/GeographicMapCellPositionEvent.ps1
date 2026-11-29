# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.event

class GeographicMapCellPositionEvent : AllBinaryEventObject {
    [object] $geographicMapCellPosition = $null

    [void] initFields_GeographicMapCellPositionEvent() {
        $this.geographicMapCellPosition = [CellPositionFactory]::getInstance_0().NONE
    }
    [object] jinit_GeographicMapCellPositionEvent_2($anyType, $geographicMapCellPosition_l) {
        $this.jinit_AllBinaryEventObject_1($anyType)
        $this.initFields_GeographicMapCellPositionEvent()
        $this.geographicMapCellPosition = $geographicMapCellPosition_l
        return $this
    }
    [void] init_1($anyType) {
        $this.setSource_1($anyType)
    }
    [void] setGeographicMapCellPosition_1($geographicMapCellPosition_l) {
        $this.geographicMapCellPosition = $geographicMapCellPosition_l
    }
    [object] getGeographicMapCellPosition_0() {
        return $this.geographicMapCellPosition
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('CellPositionEvent: ')
        $stringBuffer.append_1("`nGeographicMapCellPosition: ")
        $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($this.getGeographicMapCellPosition_0()))
        return $stringBuffer.toString_0()
        return $null
    }
}


