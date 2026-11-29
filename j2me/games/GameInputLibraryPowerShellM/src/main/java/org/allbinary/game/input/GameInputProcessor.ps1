# Generated Code Do Not Modify
# package org.allbinary.game.input

class GameInputProcessor : JObject {
    static [object] $instance = $null

    static GameInputProcessor() {
        [GameInputProcessor]::instance = [GameInputProcessor]::new().jinit_GameInputProcessor_0()
    }

    [void] initFields_GameInputProcessor() {
    }
    static [object] getInstance_0() {
        return [GameInputProcessor]::instance
        return $null
    }
    [object] jinit_GameInputProcessor_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
    }
    [void] processReleasedEvent_2($allbinaryLayerManager, $gameKeyEvent) {
    }
    [void] processAnalog_3($allbinaryLayerManager, $gameKeyEvent, $analogValue) {
    }
    [void] process_2($allbinaryLayerManager, $keyAsInteger) {
    }
    [void] processReleased_2($allbinaryLayerManager, $keyAsInteger) {
    }
}


