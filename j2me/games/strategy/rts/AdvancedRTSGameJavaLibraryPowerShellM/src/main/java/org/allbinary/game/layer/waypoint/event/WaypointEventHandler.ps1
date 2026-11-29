# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint.event

class WaypointEventHandler : BasicEventHandler {

    [void] initFields_WaypointEventHandler() {
    }
    [object] jinit_WaypointEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_WaypointEventHandler()
        return $this
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $waypointEventListenerInterface = ($eventListenerInterface)
        $waypointEventListenerInterface.onWaypointEvent_1($eventObject)
    }
}


