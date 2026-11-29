# Generated Code Do Not Modify
# package org.allbinary.game.tracking

class TrackingEventHandler : BasicEventHandler {
    static [object] $instance = $null

    static TrackingEventHandler() {
        [TrackingEventHandler]::instance = [TrackingEventHandler]::new().jinit_TrackingEventHandler_0()
    }

    [void] initFields_TrackingEventHandler() {
    }
    static [object] getInstance_0() {
        return [TrackingEventHandler]::instance
        return $null
    }
    [object] jinit_TrackingEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_TrackingEventHandler()
        return $this
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $trackingEventListenerInterface = $eventListenerInterface
        $trackingEventListenerInterface.onMovement_1($eventObject)
    }
}


