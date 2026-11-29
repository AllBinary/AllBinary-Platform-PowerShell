# Generated Code Do Not Modify
# package org.allbinary.game.midlet

class DemoGameMidletEventHandler : BasicEventHandler {
    static [object] $gameKeyEventHandler = $null

    static DemoGameMidletEventHandler() {
        [DemoGameMidletEventHandler]::gameKeyEventHandler = [DemoGameMidletEventHandler]::new().jinit_DemoGameMidletEventHandler_0()
    }

    [void] initFields_DemoGameMidletEventHandler() {
    }
    [object] jinit_DemoGameMidletEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_DemoGameMidletEventHandler()
        return $this
    }
    static [object] getInstance_0() {
        return [DemoGameMidletEventHandler]::gameKeyEventHandler
        return $null
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $demoGameMidletEventListener = $eventListenerInterface
        $demoGameMidletEventListener.onDemoGameMidletEvent_1($eventObject)
    }
}


