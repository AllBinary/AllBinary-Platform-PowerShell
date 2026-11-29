# Generated Code Do Not Modify
# package org.allbinary.game.configuration

class GameConfigurationGauge : Gauge {

    [void] initFields_GameConfigurationGauge() {
    }
    [object] jinit_GameConfigurationGauge_1($gameConfiguration) {
        $this.jinit_Gauge_4($gameConfiguration.getName_0(), $gameConfiguration.isModifiable_0().booleanValue_0(), [JR]::i32($gameConfiguration.getMaxValue_0().intValue_0() - $gameConfiguration.getMinValue_0().intValue_0()), [JR]::i32($gameConfiguration.getValue_0().intValue_0() - $gameConfiguration.getMinValue_0().intValue_0()))
        $this.initFields_GameConfigurationGauge()
        return $this
    }
}


