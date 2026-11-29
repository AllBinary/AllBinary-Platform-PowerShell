# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.event

class LastDisplayChangeEventHandler : BasicEventHandler {
    static [object] $SINGLETON = $null

    static LastDisplayChangeEventHandler() {
        [LastDisplayChangeEventHandler]::SINGLETON = [LastDisplayChangeEventHandler]::new().jinit_LastDisplayChangeEventHandler_0()
    }

    [void] initFields_LastDisplayChangeEventHandler() {
    }
    static [object] getInstance_0() {
        return [LastDisplayChangeEventHandler]::SINGLETON
        return $null
    }
    [object] jinit_LastDisplayChangeEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_LastDisplayChangeEventHandler()
        return $this
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $displayChangeEventListener = ($eventListenerInterface)
        $displayChangeEventListener.onDisplayChangeEvent_1($eventObject)
    }
}


