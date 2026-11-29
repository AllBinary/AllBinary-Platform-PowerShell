# Generated Code Do Not Modify
# package org.allbinary.bounds.event

class BoundsChangeEventHandler : BasicEventHandler {
    static [object] $SINGLETON = $null

    static BoundsChangeEventHandler() {
        [BoundsChangeEventHandler]::SINGLETON = [BoundsChangeEventHandler]::new().jinit_BoundsChangeEventHandler_0()
    }

    [void] initFields_BoundsChangeEventHandler() {
    }
    [object] jinit_BoundsChangeEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_BoundsChangeEventHandler()
        return $this
    }
    static [object] getInstance_0() {
        return [BoundsChangeEventHandler]::SINGLETON
        return $null
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $boundsChangeEventListener = $eventListenerInterface
        $boundsChangeEventListener.onBoundsChangeEvent_1($eventObject)
    }
}


