# Generated Code Do Not Modify
# package org.allbinary.game.midlet

class GameMidletEventHandler : BasicEventHandler {
    static [object] $gameKeyEventHandler = $null

    static GameMidletEventHandler() {
        [GameMidletEventHandler]::gameKeyEventHandler = [GameMidletEventHandler]::new().jinit_GameMidletEventHandler_0()
    }

    [void] initFields_GameMidletEventHandler() {
    }
    [object] jinit_GameMidletEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_GameMidletEventHandler()
        return $this
    }
    static [object] getInstance_0() {
        return [GameMidletEventHandler]::gameKeyEventHandler
        return $null
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $gameMidletEventListener = $eventListenerInterface
        $gameMidletEventListener.onGameEnd_1($eventObject)
    }
}


