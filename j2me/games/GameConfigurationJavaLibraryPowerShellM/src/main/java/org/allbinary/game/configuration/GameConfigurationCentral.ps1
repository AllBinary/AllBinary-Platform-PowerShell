# Generated Code Do Not Modify
# package org.allbinary.game.configuration

class GameConfigurationCentral : JObject {
    [object] $logUtil = $null
    [object] $SCALE = $null
    [object] $ORIENTATION = $null
    [object] $SENSOR_UPDATE_RATE = $null
    [object] $VIBRATION = $null
    [object] $CHALLENGE_LEVEL = $null
    [object] $COLLIDE_DAMAGE = $null
    [object] $DURABILITY_CHALLENGE_LEVEL = $null
    [object] $SPEED_CHALLENGE_LEVEL = $null
    [object] $ATTACK_CHALLENGE_LEVEL = $null
    [object] $CONTROL_LEVEL = $null
    [object] $PLAYER_INPUT_WAIT = $null
    [object] $SPEED = $null
    [object] $SOUND_VOLUME = $null
    [object] $MAX_GAME_OBJECTS = $null
    [object] $MAX_LAYERS = $null
    [object] $gameControlFidelity = 0
    static [object] $SINGLETON = $null

    static GameConfigurationCentral() {
        [GameConfigurationCentral]::SINGLETON = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_GameConfigurationCentral() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.gameControlFidelity = 36
    }
    static [object] getInstance_0() {
        if (([JR]::eq([GameConfigurationCentral]::SINGLETON, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [GameConfigurationCentral]::SINGLETON = [GameConfigurationCentral]::new().jinit_GameConfigurationCentral_0()
        }
        return [GameConfigurationCentral]::SINGLETON
        return $null
    }
    [object] jinit_GameConfigurationCentral_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameConfigurationCentral()
        $smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
        $this.SCALE = [GameConfiguration]::new().jinit_GameConfiguration_4('Scale', $smallIntegerSingletonFactory.getAt_1(2), $smallIntegerSingletonFactory.getAt_1(2), $smallIntegerSingletonFactory.getAt_1(3))
        $this.ORIENTATION = [GameConfiguration]::new().jinit_GameConfiguration_4('Orientation', $smallIntegerSingletonFactory.getAt_1(0), $smallIntegerSingletonFactory.getAt_1(0), $smallIntegerSingletonFactory.getAt_1(8))
        $this.SENSOR_UPDATE_RATE = [GameConfiguration]::new().jinit_GameConfiguration_4('Sensor Update Rate', $smallIntegerSingletonFactory.getAt_1(0), $smallIntegerSingletonFactory.getAt_1(0), $smallIntegerSingletonFactory.getAt_1(3))
        $this.VIBRATION = [GameConfiguration]::new().jinit_GameConfiguration_4('Vibration', $smallIntegerSingletonFactory.getAt_1(0), $smallIntegerSingletonFactory.getAt_1(0), $smallIntegerSingletonFactory.getAt_1(3))
        $this.CHALLENGE_LEVEL = [GameConfiguration]::new().jinit_GameConfiguration_4('Global Challenge Level', $smallIntegerSingletonFactory.getAt_1(3), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(10))
        $this.COLLIDE_DAMAGE = [GameConfiguration]::new().jinit_GameConfiguration_4('Collide Damage Challenge Level', $smallIntegerSingletonFactory.getAt_1(3), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(10))
        $this.DURABILITY_CHALLENGE_LEVEL = [GameConfiguration]::new().jinit_GameConfiguration_4('Enemy Durability Challenge Level', $smallIntegerSingletonFactory.getAt_1(3), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(10))
        $this.SPEED_CHALLENGE_LEVEL = [GameConfiguration]::new().jinit_GameConfiguration_4('Enemy Speed Challenge Level', $smallIntegerSingletonFactory.getAt_1(3), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(10))
        $this.ATTACK_CHALLENGE_LEVEL = [GameConfiguration]::new().jinit_GameConfiguration_4('Enemy Attack Challenge Level', $smallIntegerSingletonFactory.getAt_1(3), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(10))
        $this.CONTROL_LEVEL = [GameConfiguration]::new().jinit_GameConfiguration_4('Control Fidelity', $smallIntegerSingletonFactory.getAt_1(5), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(10))
        $this.PLAYER_INPUT_WAIT = [GameConfiguration]::new().jinit_GameConfiguration_4('Input Wait', $smallIntegerSingletonFactory.getAt_1(5), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(10))
        $this.SPEED = [GameConfiguration]::new().jinit_GameConfiguration_4('Game Speed (Device Specific)', $smallIntegerSingletonFactory.getAt_1(5), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(10))
        $this.SOUND_VOLUME = [GameConfiguration]::new().jinit_GameConfiguration_4('Sound Volume', $smallIntegerSingletonFactory.getAt_1(6), $smallIntegerSingletonFactory.getAt_1(0), $smallIntegerSingletonFactory.getAt_1(10))
        $this.MAX_GAME_OBJECTS = [GameConfiguration]::new().jinit_GameConfiguration_4('Max Game Objects', $smallIntegerSingletonFactory.getAt_1(20), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(50))
        $this.MAX_LAYERS = [GameConfiguration]::new().jinit_GameConfiguration_4('Max Layers', $smallIntegerSingletonFactory.getAt_1(20), $smallIntegerSingletonFactory.getAt_1(1), $smallIntegerSingletonFactory.getAt_1(50))
        return $this
    }
    [void] load_1($abeClientInformation) {
        $commonStrings = [CommonStrings]::getInstance_0()
        try {
            $smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
            $keyValuePersistance = [GameConfigurationPersistanceSingleton]::getInstance_0()
            $keyValuePersistance.clear_0()
            $keyValuePersistance.loadAll_1($abeClientInformation)
            $list = $keyValuePersistance.getIds_0()
            if (($list.size_0() -gt 0)) {
                $hashtable = $keyValuePersistance.get_1(0)
                $anyType = $this.SCALE.getName_0()
                $value = $hashtable.get_1($anyType)
                $this.SCALE.setValue_1($smallIntegerSingletonFactory.getAt_1([JInteger]::valueOf_1($value).intValue_0()))
            } else {
                $this.logUtil.putF_3('No Game Configuration To Load', $this, $commonStrings.LOAD)
            }
        } catch {
            $jcaughtN70552 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70552, [Exception])) {
                $e = $jcaughtN70552
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.LOAD, $e)
            } else {
                throw $jcaughtN70552
            }
        }
    }
    [void] setGameControlFidelity_1($gameControlFidelity_l) {
        $this.gameControlFidelity = $gameControlFidelity_l
    }
    [object] getGameControlFidelity_0() {
        return $this.gameControlFidelity
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $commonStrings = [CommonSeps]::getInstance_0()
        $stringBuffer.append_1($commonStrings.COMMA_SEP)
        $stringBuffer.append_1($this.SCALE.getName_0())
        $stringBuffer.append_1($commonStrings.EQUALS)
        $stringBuffer.appendint_1([JR]::d2i($this.SCALE.getValue_0().intValue_0()))
        $stringBuffer.append_1($commonStrings.COMMA_SEP)
        $stringBuffer.append_1($this.ORIENTATION.getName_0())
        $stringBuffer.append_1($commonStrings.EQUALS)
        $stringBuffer.appendint_1([JR]::d2i($this.ORIENTATION.getValue_0().intValue_0()))
        $stringBuffer.append_1($commonStrings.COMMA_SEP)
        $stringBuffer.append_1($this.SENSOR_UPDATE_RATE.getName_0())
        $stringBuffer.append_1($commonStrings.EQUALS)
        $stringBuffer.appendint_1([JR]::d2i($this.SENSOR_UPDATE_RATE.getValue_0().intValue_0()))
        $stringBuffer.append_1($commonStrings.COMMA_SEP)
        $stringBuffer.append_1($this.VIBRATION.getName_0())
        $stringBuffer.append_1($commonStrings.EQUALS)
        $stringBuffer.appendint_1([JR]::d2i($this.VIBRATION.getValue_0().intValue_0()))
        $stringBuffer.append_1($commonStrings.COMMA_SEP)
        $stringBuffer.append_1($this.CHALLENGE_LEVEL.getName_0())
        $stringBuffer.append_1($commonStrings.EQUALS)
        $stringBuffer.appendint_1([JR]::d2i($this.CHALLENGE_LEVEL.getValue_0().intValue_0()))
        $stringBuffer.append_1($commonStrings.COMMA_SEP)
        $stringBuffer.append_1($this.COLLIDE_DAMAGE.getName_0())
        $stringBuffer.append_1($commonStrings.EQUALS)
        $stringBuffer.appendint_1([JR]::d2i($this.COLLIDE_DAMAGE.getValue_0().intValue_0()))
        $stringBuffer.append_1($commonStrings.COMMA_SEP)
        $stringBuffer.append_1($this.DURABILITY_CHALLENGE_LEVEL.getName_0())
        $stringBuffer.append_1($commonStrings.EQUALS)
        $stringBuffer.appendint_1([JR]::d2i($this.DURABILITY_CHALLENGE_LEVEL.getValue_0().intValue_0()))
        $stringBuffer.append_1($commonStrings.COMMA_SEP)
        $stringBuffer.append_1($this.SPEED_CHALLENGE_LEVEL.getName_0())
        $stringBuffer.append_1($commonStrings.EQUALS)
        $stringBuffer.appendint_1([JR]::d2i($this.SPEED_CHALLENGE_LEVEL.getValue_0().intValue_0()))
        $stringBuffer.append_1($commonStrings.COMMA_SEP)
        $stringBuffer.append_1($this.ATTACK_CHALLENGE_LEVEL.getName_0())
        $stringBuffer.append_1($commonStrings.EQUALS)
        $stringBuffer.appendint_1([JR]::d2i($this.ATTACK_CHALLENGE_LEVEL.getValue_0().intValue_0()))
        $stringBuffer.append_1($commonStrings.COMMA_SEP)
        $stringBuffer.append_1($this.CONTROL_LEVEL.getName_0())
        $stringBuffer.append_1($commonStrings.EQUALS)
        $stringBuffer.appendint_1([JR]::d2i($this.CONTROL_LEVEL.getValue_0().intValue_0()))
        $stringBuffer.append_1($commonStrings.COMMA_SEP)
        $stringBuffer.append_1($this.SPEED.getName_0())
        $stringBuffer.append_1($commonStrings.EQUALS)
        $stringBuffer.appendint_1([JR]::d2i($this.SPEED.getValue_0().intValue_0()))
        $stringBuffer.append_1($commonStrings.COMMA_SEP)
        $stringBuffer.append_1($this.MAX_GAME_OBJECTS.getName_0())
        $stringBuffer.append_1($commonStrings.EQUALS)
        $stringBuffer.appendint_1([JR]::d2i($this.MAX_GAME_OBJECTS.getValue_0().intValue_0()))
        $stringBuffer.append_1($commonStrings.COMMA_SEP)
        $stringBuffer.append_1($this.MAX_LAYERS.getName_0())
        $stringBuffer.append_1($commonStrings.EQUALS)
        $stringBuffer.appendint_1([JR]::d2i($this.MAX_LAYERS.getValue_0().intValue_0()))
        return $stringBuffer.toString_0()
        return $null
    }
}


