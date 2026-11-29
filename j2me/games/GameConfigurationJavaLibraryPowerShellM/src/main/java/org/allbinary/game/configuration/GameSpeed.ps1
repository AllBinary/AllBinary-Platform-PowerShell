# Generated Code Do Not Modify
# package org.allbinary.game.configuration

class GameSpeed : JObject {
    static [object] $instance = $null

    static GameSpeed() {
        [GameSpeed]::instance = [GameSpeed]::new().jinit_GameSpeed_0()
    }

    [void] initFields_GameSpeed() {
    }

    [object] jinit_GameSpeed_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameSpeed()
        return $this
    }
    [object] getSpeed_0() {
        $speedGameConfiguration = [GameConfigurationCentral]::getInstance_0().SPEED
        return ([JR]::i32([JR]::i32($speedGameConfiguration.getMaxValue_0().intValue_0() - $speedGameConfiguration.getValue_0().intValue_0()) + 1))
        return $null
    }
    [object] getDelay_0() {
        $speedGameConfiguration = [GameConfigurationCentral]::getInstance_0().SPEED
        return [JR]::imul(19, ([JR]::i32($speedGameConfiguration.getMaxValue_0().intValue_0() - $speedGameConfiguration.getValue_0().intValue_0())))
        return $null
    }
    static [object] getInstance_0() {
        return [GameSpeed]::instance
        return $null
    }
}


