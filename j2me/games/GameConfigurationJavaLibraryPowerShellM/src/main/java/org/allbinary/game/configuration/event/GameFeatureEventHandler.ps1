# Generated Code Do Not Modify
# package org.allbinary.game.configuration.event

class GameFeatureEventHandler : BasicEventHandler {
    static [object] $gameKeyEventHandler = $null

    static GameFeatureEventHandler() {
        [GameFeatureEventHandler]::gameKeyEventHandler = [GameFeatureEventHandler]::new().jinit_GameFeatureEventHandler_0()
    }

    [void] initFields_GameFeatureEventHandler() {
    }
    [object] jinit_GameFeatureEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_GameFeatureEventHandler()
        return $this
    }
    static [object] getInstance_0() {
        return [GameFeatureEventHandler]::gameKeyEventHandler
        return $null
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $gameFeatureListenerInterface = ($eventListenerInterface)
        $gameFeatureListenerInterface.onGameFeatureChange_1($eventObject)
    }
}


