# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance

class GameConfigurationPersistanceSingleton : KeyValuePersistance {
    static [object] $GAME_PERSISTANCE = $null

    static GameConfigurationPersistanceSingleton() {
        [GameConfigurationPersistanceSingleton]::GAME_PERSISTANCE = [GameConfigurationPersistanceSingleton]::new().jinit_GameConfigurationPersistanceSingleton_0()
    }

    [void] initFields_GameConfigurationPersistanceSingleton() {
    }
    static [object] getInstance_0() {
        return [GameConfigurationPersistanceSingleton]::GAME_PERSISTANCE
        return $null
    }
    [object] jinit_GameConfigurationPersistanceSingleton_0() {
        $this.jinit_KeyValuePersistance_1([GamePersistanceStrings]::getInstance_0().SAVED_GAME_CONFIGURATION_RECORD_ID)
        $this.initFields_GameConfigurationPersistanceSingleton()
        return $this
    }
}


