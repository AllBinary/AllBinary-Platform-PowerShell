# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital.event

class CapitalEventHandler : BasicEventHandler {

    [void] initFields_CapitalEventHandler() {
    }
    [object] jinit_CapitalEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_CapitalEventHandler()
        return $this
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $capitalEventListenerInterface = ($eventListenerInterface)
        $capitalEventListenerInterface.onCapitalChangeEvent_1($eventObject)
    }
}


