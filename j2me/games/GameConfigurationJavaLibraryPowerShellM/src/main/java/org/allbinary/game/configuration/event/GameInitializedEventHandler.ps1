# Generated Code Do Not Modify
# package org.allbinary.game.configuration.event

class GameInitializedEventHandler : BasicEventHandler {
    static [object] $gameKeyEventHandler = $null

    static GameInitializedEventHandler() {
        [GameInitializedEventHandler]::gameKeyEventHandler = [GameInitializedEventHandler]::new().jinit_GameInitializedEventHandler_0()
    }

    [void] initFields_GameInitializedEventHandler() {
    }
    [object] jinit_GameInitializedEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_GameInitializedEventHandler()
        return $this
    }
    static [object] getInstance_0() {
        return [GameInitializedEventHandler]::gameKeyEventHandler
        return $null
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $gameInitializedListenerInterface = ($eventListenerInterface)
        $gameInitializedListenerInterface.onGameInitialized_1($eventObject)
    }
}


