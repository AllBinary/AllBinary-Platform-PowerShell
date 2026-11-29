# Generated Code Do Not Modify
# package org.allbinary.layer.event

class ScrollMapEventHandler : BasicEventHandler {
    static [object] $SINGLETON = $null

    static ScrollMapEventHandler() {
        [ScrollMapEventHandler]::SINGLETON = [ScrollMapEventHandler]::new().jinit_ScrollMapEventHandler_0()
    }

    [void] initFields_ScrollMapEventHandler() {
    }
    [object] jinit_ScrollMapEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_ScrollMapEventHandler()
        return $this
    }
    static [object] getInstance_0() {
        return [ScrollMapEventHandler]::SINGLETON
        return $null
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $scrollMapEventListenerInterface = ($eventListenerInterface)
        $scrollMapEventListenerInterface.onMoveEvent_1($eventObject)
    }
}


