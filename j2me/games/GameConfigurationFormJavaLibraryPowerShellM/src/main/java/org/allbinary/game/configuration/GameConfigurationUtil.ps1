# Generated Code Do Not Modify
# package org.allbinary.game.configuration

class GameConfigurationUtil : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $GAUGE_UPDATE = $null
    [object] $FROM = $null
    [object] $TO = $null
    [object] $COMPETITION_VALUE = 0
    static [object] $instance = $null

    static GameConfigurationUtil() {
        [GameConfigurationUtil]::instance = [GameConfigurationUtil]::new().jinit_GameConfigurationUtil_0()
    }

    [void] initFields_GameConfigurationUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.GAUGE_UPDATE = 'Gauge Update: '
        $this.FROM = ' from: '
        $this.TO = ' to: '
        $this.COMPETITION_VALUE = 1
    }

    [object] jinit_GameConfigurationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameConfigurationUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [GameConfigurationUtil]::instance
        return $null
    }
    [void] change_2($gameOptionsForm, $gauge) {
        $this.update_1($gauge)
        $gameConfigurationSingleton = [GameConfigurationSingleton]::getInstance_0()
        $gameConfiguration = $gameConfigurationSingleton.getInstanceByName_1($gauge.getLabel_0())
        $this.updateChallange_2($gameOptionsForm, $gameConfiguration)
    }
    [void] update_1($gauge) {
        $gameConfigurationSingleton = [GameConfigurationSingleton]::getInstance_0()
        $gameConfiguration = $gameConfigurationSingleton.getInstanceByName_1($gauge.getLabel_0())
        $smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
        $value = $smallIntegerSingletonFactory.getAt_1(($gauge.getValue_0() + $gameConfiguration.getMinValue_0().intValue_0()))
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.GAUGE_UPDATE)
        $stringBuffer.append_1($gameConfiguration.getName_0())
        $stringBuffer.append_1($this.FROM)
        $stringBuffer.appendint_1($gameConfiguration.getValue_0().intValue_0())
        $stringBuffer.append_1($this.TO)
        $stringBuffer.appendint_1($value.intValue_0())
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.UPDATE)
        $gameConfiguration.setValue_1($value)
    }
    [void] setDefault_1($gauge) {
        $gameConfigurationSingleton = [GameConfigurationSingleton]::getInstance_0()
        $gameConfiguration = $gameConfigurationSingleton.getInstanceByName_1($gauge.getLabel_0())
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Gauge Default: ')
        $stringBuffer.append_1($gameConfiguration.getName_0())
        $stringBuffer.append_1($this.TO)
        $stringBuffer.appendint_1($gameConfiguration.getDefaultValue_0().intValue_0())
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'setDefault')
        $gauge.setValue_1([JR]::i32($gameConfiguration.getDefaultValue_0().intValue_0() - $gameConfiguration.getMinValue_0().intValue_0()))
        $gameConfiguration.setValue_1($gameConfiguration.getDefaultValue_0())
    }
    [void] updateChallange_2($gameOptionsForm, $gameConfiguration) {
        $gameConfigurationSingleton = [GameConfigurationSingleton]::getInstance_0()
        $gameConfigurationCentral = [GameConfigurationCentral]::getInstance_0()
        if (([JR]::eq($gameConfiguration, $gameConfigurationCentral.CHALLENGE_LEVEL))) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'updateChallange')
            $gameConfigurationCentral.COLLIDE_DAMAGE.setValue_1($gameConfiguration.getValue_0())
            $gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.setValue_1($gameConfiguration.getValue_0())
            $gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.setValue_1($gameConfiguration.getValue_0())
            $gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setValue_1($gameConfiguration.getValue_0())
            $size = $gameOptionsForm.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $item = $gameOptionsForm.get_1($index)
                if ([JR]::instanceOf($item, [GameConfigurationGauge])) {
                    $gauge = $item
                    $name = $item.getLabel_0()
                    $nextGameConfiguration = $gameConfigurationSingleton.getInstanceByName_1($name)
                    if (([JR]::eq($nextGameConfiguration, $gameConfigurationCentral.COLLIDE_DAMAGE))) {
                        $gauge.setValue_1([JR]::i32($gameConfigurationCentral.COLLIDE_DAMAGE.getValue_0().intValue_0() - $gameConfiguration.getMinValue_0().intValue_0()))
                    } elseif (([JR]::eq($nextGameConfiguration, $gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL))) {
                        $gauge.setValue_1([JR]::i32($gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.getValue_0().intValue_0() - $gameConfiguration.getMinValue_0().intValue_0()))
                    } elseif (([JR]::eq($nextGameConfiguration, $gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL))) {
                        $gauge.setValue_1([JR]::i32($gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.getValue_0().intValue_0() - $gameConfiguration.getMinValue_0().intValue_0()))
                    } elseif (([JR]::eq($nextGameConfiguration, $gameConfigurationCentral.SPEED_CHALLENGE_LEVEL))) {
                        $gauge.setValue_1([JR]::i32($gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.getValue_0().intValue_0() - $gameConfiguration.getMinValue_0().intValue_0()))
                    }
                }
            }
        }
    }
    [void] updateCompetitionValue_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'updateCompetitionValue')
        $gameConfigurationCentral = [GameConfigurationCentral]::getInstance_0()
        $this.COMPETITION_VALUE = [JR]::i32([JR]::i32([JR]::i32($gameConfigurationCentral.COLLIDE_DAMAGE.getValue_0().intValue_0() + $gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.getValue_0().intValue_0()) + $gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.getValue_0().intValue_0()) + $gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.getValue_0().intValue_0())
        $this.COMPETITION_VALUE = (([int]$this.COMPETITION_VALUE -shr 2))
    }
    [object] getCompetitionValue_0() {
        return $this.COMPETITION_VALUE
        return $null
    }
}


