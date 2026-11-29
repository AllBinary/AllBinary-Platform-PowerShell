# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance

class GamePersistanceSingleton : KeyValuePersistance {
    static [object] $GAME_PERSISTANCE = $null

    static GamePersistanceSingleton() {
        [GamePersistanceSingleton]::GAME_PERSISTANCE = [GamePersistanceSingleton]::new().jinit_GamePersistanceSingleton_0()
    }

    [void] initFields_GamePersistanceSingleton() {
    }
    static [object] getInstance_0() {
        return [GamePersistanceSingleton]::GAME_PERSISTANCE
        return $null
    }
    [object] jinit_GamePersistanceSingleton_0() {
        $this.jinit_KeyValuePersistance_1([GamePersistanceStrings]::getInstance_0().SAVED_GAME_RECORD_ID)
        $this.initFields_GamePersistanceSingleton()
        return $this
    }
}


