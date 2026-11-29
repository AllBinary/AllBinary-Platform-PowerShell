# Generated Code Do Not Modify
# package org.allbinary.game.configuration

class GameOptionsForm : CommandForm {
    [object] $meUtil = $null

    [void] initFields_GameOptionsForm() {
        $this.meUtil = [MIDPUtil]::getInstance_0()
    }
    [object] jinit_GameOptionsForm_4($commandListener, $title_l, $backgrounBasicColor, $foregroundBasicColor) {
        $this.jinit_CommandForm_4($commandListener, $title_l, $backgrounBasicColor, $foregroundBasicColor)
        $this.initFields_GameOptionsForm()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $this.addConfiguration_0()
        $gameFeatureFormUtil = [GameFeatureFormUtil]::getInstance_0()
        $gameFeatureFormUtil.addChoiceGroup_3($this, [GameFeatureChoiceGroups]::getExclusiveInstance_0().get_0(), [Choice]::EXCLUSIVE)
        $gameFeatureFormUtil.addChoiceGroup_3($this, [GameFeatureChoiceGroups]::getMultipleInstance_0().get_0(), [Choice]::MULTIPLE)
        $this.initCommands_1($commandListener)
        $this.setItemStateListener_1([GameFeatureItemStateListener]::new().jinit_GameFeatureItemStateListener_1($this))
        $this.addTextFieldsIfSimulated_0()
        return $this
    }
    [void] closeClientInformation_1($abeClientInformation) {
        ([CommandForm]$this).close_0()
        $this.save_1($abeClientInformation)
    }
    [void] addTextFieldsIfSimulated_0() {
        $key = [OrientationData]::getInstance_0().ORIENTATION_SENSOR_INPUT
        $hashtable = [GameFeatureChoiceGroups]::getExclusiveInstance_0().get_0()
        if ((-not [JR]::isNull($hashtable))) {
            $listCanBeNull = $hashtable.get_1($key)
            if ((-not [JR]::isNull($listCanBeNull))) {
                $list = $listCanBeNull
                if ($list.contains_1([SensorFeatureFactory]::getInstance_0().SIMULATED_ORIENTATION_SENSORS)) {
                    $this.addTextFields_0()
                }
            }
        }
    }
    [void] addTextFields_0() {
        $hashtable = [GameConfigurationTextInput]::getHashtable_0()
        $size = $hashtable.size_0()
        $objectArray = [HashtableUtil]::getInstance_0().getKeysAsArray_1($hashtable)
        $gameConfigurationTextInput = $null
        $textField = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $gameConfigurationTextInput = $hashtable.get_1($objectArray[$index])
            $textField = [TextField]::new().jinit_TextField_4($gameConfigurationTextInput.getLabel_0(), $gameConfigurationTextInput.getText_0(), 30, [TextField]::ANY)
            $this.meUtil.appendItem_2($this, $textField)
        }
    }
    [void] addConfiguration_0() {
        $METHOD_NAME = 'addConfiguration'
        $NAME = 'Name: '
        $list = [GameConfigurationSingleton]::getInstance_0().getOptionsBasicArrayList_0()
        $GAUGE_CHANGE = [MyCommandsFactory]::getInstance_0().GAUGE_CHANGE
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        $size = $list.size_0()
        $gameConfiguration = $null
        $gauge = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $gameConfiguration = $list.objectArray[$index]
            $stringMaker.delete_2(0, $stringMaker.length_0())
            $this.logUtil.putF_3($stringMaker.append_1($NAME).append_1($gameConfiguration.toString_0()).toString_0(), $this, $METHOD_NAME)
            $gauge = [GameConfigurationGauge]::new().jinit_GameConfigurationGauge_1($gameConfiguration)
            $gauge.setDefaultCommand_1($GAUGE_CHANGE)
            $gauge.setItemCommandListener_1([GameFeatureItemCommandListener]::new().jinit_GameFeatureItemCommandListener_1($this))
            $this.meUtil.appendItem_2($this, $gauge)
        }
    }
    [void] initCommands_1($cmdListener) {
        $gameCommandsFactory = [GameCommandsFactory]::getInstance_0()
        $this.removeAllCommands_0()
        $this.addCommand_1($gameCommandsFactory.CLOSE_OPTIONS)
        $this.addCommand_1($gameCommandsFactory.DEFAULT_OPTIONS)
        $this.setCommandListener_1($cmdListener)
    }
    [void] save_1($abeClientInformation) {
        $size = $this.size_0()
        $item = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $item = $this.get_1($index)
            if ([JR]::instanceOf($item, [GameConfigurationGauge])) {
                [GameConfigurationUtil]::getInstance_0().update_1($item)
            } elseif ([JR]::instanceOf($item, [TextField])) {
                [GameConfigurationTextInput]::update_1($item)
            }
        }
        [GameConfigurationUtil]::getInstance_0().updateCompetitionValue_0()
        $hashtable = [StdUtil]::getInstance_0().createHashtable_0()
        $SCALE = [GameConfigurationCentral]::getInstance_0().SCALE
        $hashtable.put_2($SCALE.getName_0(), [JInteger]::toString_1($SCALE.getValue_0().intValue_0()))
        $keyValuePersistance = [GameConfigurationPersistanceSingleton]::getInstance_0()
        $keyValuePersistance.clear_0()
        $keyValuePersistance.loadAll_1($abeClientInformation)
        $list = $keyValuePersistance.getIds_0()
        $keyValuePersistance.save_2($abeClientInformation, $hashtable)
        $size2 = $list.size_0()
        $integer = $null
        $index = 0
        for (; ($index -lt $size2); $index++) {
            $integer = $list.objectArray[$index]
            $keyValuePersistance.delete_2($abeClientInformation, $integer.intValue_0())
        }
    }
}


