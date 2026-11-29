# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit

class UnitWaypointStrings : JObject {
    [object] $PATHING = $null
    [object] $WANDERING = $null
    [object] $THINKING = $null
    [object] $THINKING_ABOUT_TARGET = $null
    [object] $TARGET = $null
    [object] $KILL = $null
    [object] $STOP = $null
    [object] $WAYPOINT_DESTROYED_SHORT = $null
    [object] $WAYPOINT_DESTROYED = $null
    [object] $ALL_VISITED_SHORT = $null
    [object] $ALL_VISITED = $null
    [object] $ALREADY_THERE_SHORT = $null
    [object] $ALREADY_THERE = $null
    [object] $NEXT_PATH_NODE = $null
    [object] $_ALL_VISITED_SHORT = $null
    [object] $_ALREADY_THERE_SHORT = $null
    [object] $VISITED_MOST_OF_THE_PATH = $null
    [object] $RETURNING_AS_WAYPOINT_PATH_LIST = $null
    static [object] $instance = $null

    static UnitWaypointStrings() {
        [UnitWaypointStrings]::instance = [UnitWaypointStrings]::new().jinit_UnitWaypointStrings_0()
    }

    [void] initFields_UnitWaypointStrings() {
        $this.PATHING = 'Pathing'
        $this.WANDERING = 'Order?'
        $this.THINKING = 'Thinking'
        $this.THINKING_ABOUT_TARGET = 'Hmmm'
        $this.TARGET = 'Target'
        $this.KILL = 'Kill!'
        $this.STOP = 'Stop'
        $this.WAYPOINT_DESTROYED_SHORT = 'Uh Oh'
        $this.WAYPOINT_DESTROYED = 'Waypoint Destroyed'
        $this.ALL_VISITED_SHORT = 'Arrived'
        $this.ALL_VISITED = 'All Visited'
        $this.ALREADY_THERE_SHORT = 'Again?'
        $this.ALREADY_THERE = 'Already There'
        $this.NEXT_PATH_NODE = ([CommonLabels]::getInstance_0().NEXT + ' Path Node')
        $this._ALL_VISITED_SHORT = ' Arrived'
        $this._ALREADY_THERE_SHORT = ' Again?'
        $this.VISITED_MOST_OF_THE_PATH = ' visited most of the path'
        $this.RETURNING_AS_WAYPOINT_PATH_LIST = ' returning as waypointPathsList was runningWaypointPathList'
    }

    [object] jinit_UnitWaypointStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_UnitWaypointStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [UnitWaypointStrings]::instance
        return $null
    }
}


