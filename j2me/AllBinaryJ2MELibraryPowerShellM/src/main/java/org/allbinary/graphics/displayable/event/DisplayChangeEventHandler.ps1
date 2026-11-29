# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.event

class DisplayChangeEventHandler : BasicEventHandler {
    static [object] $SINGLETON = $null

    static DisplayChangeEventHandler() {
        [DisplayChangeEventHandler]::SINGLETON = [DisplayChangeEventHandler]::new().jinit_DisplayChangeEventHandler_0()
    }

    [void] initFields_DisplayChangeEventHandler() {
    }
    static [object] getInstance_0() {
        return [DisplayChangeEventHandler]::SINGLETON
        return $null
    }
    [object] jinit_DisplayChangeEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_DisplayChangeEventHandler()
        return $this
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $displayChangeEventListener = ($eventListenerInterface)
        $displayChangeEventListener.onDisplayChangeEvent_1($eventObject)
    }
}


