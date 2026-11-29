# Generated Code Do Not Modify
# package org.allbinary.game.layer

class RTSGameStrings : JObject {
    [object] $DRAG_TO_SPOT = $null
    [object] $NOT_YOURS = $null
    [object] $NEW_UNIT = $null
    [object] $NEW_WAYPOINT = $null
    [object] $BUILDING = $null
    [object] $UPGRADE = $null
    [object] $DOWNGRADE = $null
    [object] $NO_MONEY = $null
    [object] $SPOT_TAKEN = $null
    [object] $BUILDING_COLLISION = $null
    [object] $STRUCTURE_TO_CLOSE = $null
    [object] $MAP_EDGE = $null
    [object] $ROAD_COLLISION = $null
    [object] $SELECT_BUILD_SPOT = $null
    [object] $BUILD_ON_PATH = $null
    [object] $DRAGGABLE = $null
    static [object] $instance = $null

    static RTSGameStrings() {
        [RTSGameStrings]::instance = [RTSGameStrings]::new().jinit_RTSGameStrings_0()
    }

    [void] initFields_RTSGameStrings() {
        $this.DRAG_TO_SPOT = 'Please Drag'
        $this.NOT_YOURS = 'Not Yours'
        $this.NEW_UNIT = 'New Unit'
        $this.NEW_WAYPOINT = 'New Waypoint'
        $this.BUILDING = 'Building'
        $this.UPGRADE = 'Upgrading'
        $this.DOWNGRADE = 'Downgrading'
        $this.NO_MONEY = 'Not Enough Money'
        $this.SPOT_TAKEN = 'Spot Taken'
        $this.BUILDING_COLLISION = 'Building Collision'
        $this.STRUCTURE_TO_CLOSE = 'Building To Close'
        $this.MAP_EDGE = 'Map Edge'
        $this.ROAD_COLLISION = 'Road Collision'
        $this.SELECT_BUILD_SPOT = 'Select Build Spot'
        $this.BUILD_ON_PATH = 'Not On Path'
        $this.DRAGGABLE = 'Draggable'
    }

    [object] jinit_RTSGameStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_RTSGameStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [RTSGameStrings]::instance
        return $null
    }
}


