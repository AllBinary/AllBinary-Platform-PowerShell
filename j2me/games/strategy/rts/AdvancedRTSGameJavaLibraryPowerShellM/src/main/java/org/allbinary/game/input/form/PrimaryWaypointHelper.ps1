# Generated Code Do Not Modify
# package org.allbinary.game.input.form

class PrimaryWaypointHelper : JObject {
    [object] $waypointLayer = $null
    static [object] $instance = $null

    static PrimaryWaypointHelper() {
        [PrimaryWaypointHelper]::instance = [PrimaryWaypointHelper]::new().jinit_PrimaryWaypointHelper_0()
    }

    [void] initFields_PrimaryWaypointHelper() {
        $this.waypointLayer = [NullPathFindingLayer]::NULL_PATH_FINDING_LAYER
    }
    static [object] getInstance_0() {
        return [PrimaryWaypointHelper]::instance
        return $null
    }
    [object] jinit_PrimaryWaypointHelper_0() {
        $this.jinit_JObject_0()
        $this.initFields_PrimaryWaypointHelper()
        return $this
    }
    [object] getWaypointLayer_0() {
        return $this.waypointLayer
        return $null
    }
    [void] setWaypointLayer_1($waypointLayer_l) {
        $this.waypointLayer = $waypointLayer_l
    }
}


