# Generated Code Do Not Modify
# package org.allbinary.game.configuration

class GameConfiguration : JObject {
    [object] $name = $null
    [object] $defaultValue = $null
    [object] $value = $null
    [object] $minValue = $null
    [object] $maxValue = $null
    [object] $modifiable = $null
    static [object] $MIN_VALUE = $null

    static GameConfiguration() {
        [GameConfiguration]::MIN_VALUE = [JInteger]::MIN_VALUE
    }

    [void] initFields_GameConfiguration() {
        $this.name = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.defaultValue = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(0)
        $this.value = [GameConfiguration]::MIN_VALUE
        $this.minValue = $this.defaultValue
        $this.maxValue = $this.defaultValue
        $this.modifiable = [BooleanFactory]::getInstance_0().TRUE
    }
    [object] jinit_GameConfiguration_4($name_l, $defaultValue_l, $minValue_l, $maxValue_l) {
        $this.jinit_JObject_0()
        $this.initFields_GameConfiguration()
        $this.setName_1($name_l)
        $this.setDefaultValue_1($defaultValue_l)
        $this.value = $this.getDefaultValue_0()
        $this.setMinValue_1($minValue_l)
        $this.setMaxValue_1($maxValue_l)
        [GameConfigurationSingleton]::getInstance_0().getHashtable_0().put_2($this.getName_0(), $this)
        return $this
    }
    [void] setValue_1($value_l) {
        if ((-not [JR]::eq($this.value, $value_l))) {
            $oldValue = $this.value
            $this.value = $value_l
            [GameFeatureEventHandler]::getInstance_0().fireEvent_1([GameFeatureEvent]::new().jinit_GameFeatureEvent_2($this, [StringMaker]::new().jinit_StringMaker_0().append_1($this.name).append_1(' value: from: ').appendint_1([JR]::d2i($oldValue.intValue_0())).append_1(' to ').appendint_1([JR]::d2i($this.value.intValue_0())).toString_0()))
        }
    }
    [object] getValue_0() {
        return $this.value
        return $null
    }
    [void] setMaxValue_1($maxValue_l) {
        $this.maxValue = $maxValue_l
    }
    [object] getMaxValue_0() {
        return $this.maxValue
        return $null
    }
    [void] setMinValue_1($minValue_l) {
        $this.minValue = $minValue_l
    }
    [object] getMinValue_0() {
        return $this.minValue
        return $null
    }
    [void] setName_1($name_l) {
        $this.name = $name_l
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [void] setDefaultValue_1($defaultValue_l) {
        $this.defaultValue = $defaultValue_l
    }
    [object] getDefaultValue_0() {
        return $this.defaultValue
        return $null
    }
    [void] setDefault_0() {
        $this.setValue_1($this.getDefaultValue_0())
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Name: ')
        $stringBuffer.append_1($this.name)
        $stringBuffer.append_1(' Min: ')
        $stringBuffer.appendint_1([JR]::d2i($this.getMinValue_0().intValue_0()))
        $stringBuffer.append_1(' Max: ')
        $stringBuffer.appendint_1([JR]::d2i($this.getMaxValue_0().intValue_0()))
        $stringBuffer.append_1(' Value: ')
        $stringBuffer.appendint_1([JR]::d2i($this.getValue_0().intValue_0()))
        $stringBuffer.append_1(' Default: ')
        $stringBuffer.appendint_1([JR]::d2i($this.getDefaultValue_0().intValue_0()))
        $stringBuffer.append_1(' Modifiable: ')
        $stringBuffer.appendboolean_1($this.isModifiable_0().booleanValue_0())
        return $stringBuffer.toString_0()
        return $null
    }
    [void] setModifiable_1($modifiable_l) {
        $this.modifiable = $modifiable_l
    }
    [object] isModifiable_0() {
        return $this.modifiable
        return $null
    }
}


