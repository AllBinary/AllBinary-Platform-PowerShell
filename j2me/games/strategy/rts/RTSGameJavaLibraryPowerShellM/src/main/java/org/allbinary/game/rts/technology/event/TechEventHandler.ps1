# Generated Code Do Not Modify
# package org.allbinary.game.rts.technology.event

class TechEventHandler : BasicEventHandler {
    static [object] $eventHandler = $null

    static TechEventHandler() {
        [TechEventHandler]::eventHandler = [TechEventHandler]::new().jinit_TechEventHandler_0()
    }

    [void] initFields_TechEventHandler() {
    }
    [object] jinit_TechEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_TechEventHandler()
        return $this
    }
    static [object] getInstance_0() {
        return [TechEventHandler]::eventHandler
        return $null
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $techEventListenerInterface = ($eventListenerInterface)
        $techEventListenerInterface.onTechEvent_1($eventObject)
    }
}


