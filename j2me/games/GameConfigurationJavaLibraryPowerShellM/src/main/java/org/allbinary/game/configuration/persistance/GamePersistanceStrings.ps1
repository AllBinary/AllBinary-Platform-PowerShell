# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance

class GamePersistanceStrings : JObject {
    [object] $SAVED_GAME_RECORD_ID = $null
    [object] $SAVED_GAME_CONFIGURATION_RECORD_ID = $null
    [object] $DEFAULT_INPUT_MAPPING_RECORD_ID = $null
    [object] $SAVED_INPUT_CONFIGURATION_RECORD_ID = $null
    static [object] $instance = $null

    static GamePersistanceStrings() {
        [GamePersistanceStrings]::instance = [GamePersistanceStrings]::new().jinit_GamePersistanceStrings_0()
    }

    [void] initFields_GamePersistanceStrings() {
        $this.SAVED_GAME_RECORD_ID = '_SG'
        $this.SAVED_GAME_CONFIGURATION_RECORD_ID = '_SGC'
        $this.DEFAULT_INPUT_MAPPING_RECORD_ID = '_DIM'
        $this.SAVED_INPUT_CONFIGURATION_RECORD_ID = '_SIC'
    }

    [object] jinit_GamePersistanceStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_GamePersistanceStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [GamePersistanceStrings]::instance
        return $null
    }
}


