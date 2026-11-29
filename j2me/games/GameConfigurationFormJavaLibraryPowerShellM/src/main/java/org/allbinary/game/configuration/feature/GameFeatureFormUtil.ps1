# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature

class GameFeatureFormUtil : JObject {
    [object] $logUtil = $null
    [object] $meUtil = $null
    static [object] $instance = $null

    static GameFeatureFormUtil() {
        [GameFeatureFormUtil]::instance = [GameFeatureFormUtil]::new().jinit_GameFeatureFormUtil_0()
    }

    [void] initFields_GameFeatureFormUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.meUtil = [MIDPUtil]::getInstance_0()
    }

    [object] jinit_GameFeatureFormUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameFeatureFormUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [GameFeatureFormUtil]::instance
        return $null
    }
    [object] getChoiceGroup_3($hashtable, $name, $option) {
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        $choiceGroup = [ChoiceGroup]::new().jinit_ChoiceGroup_4($name, $option, [StringUtil]::getInstance_0().getArrayInstance_0(), [NullImage]::NULL_IMAGE_ARRAY)
        $list = $hashtable.get_1($name)
        $features = [Features]::getInstance_0()
        $ADD_CHOICE = ': Adding Choice: '
        $GET_CHOICE_GROUP = 'getChoiceGroup'
        $size = $list.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $gameFeature = $list.objectArray[$index]
            $stringMaker.delete_2(0, $stringMaker.length_0())
            $this.logUtil.putF_3($stringMaker.append_1($name).append_1($ADD_CHOICE).append_1($gameFeature.toString_0()).toString_0(), $this, $GET_CHOICE_GROUP)
            $choiceGroup.append_2($gameFeature.toString_0(), [NullImage]::NULL_IMAGE)
            if ($features.isFeature_1($gameFeature)) {
                $choiceGroup.setSelectedIndex_2($index, $true)
            }
        }
        return $choiceGroup
        return $null
    }
    [void] addChoiceGroup_3($form, $hashtable, $option) {
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        $ADDING_CHOICE_GROUP = 'Adding Choice Group: '
        $ADD_CHOICE_GROUP = 'addChoiceGroup'
        $size = $hashtable.size_0()
        $objectArray = [HashtableUtil]::getInstance_0().getKeysAsArray_1($hashtable)
        $name = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $name = $objectArray[$index]
            $stringMaker.delete_2(0, $stringMaker.length_0())
            $this.logUtil.putF_3($stringMaker.append_1($ADDING_CHOICE_GROUP).append_1($name).toString_0(), $this, $ADD_CHOICE_GROUP)
            $this.meUtil.appendItem_2($form, $this.getChoiceGroup_3($hashtable, $name, $option))
        }
    }
    [void] setDefault_1($form) {
        $size = $form.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $item = $form.get_1($index)
            if ([JR]::instanceOf($item, [GameConfigurationGauge])) {
                [GameConfigurationUtil]::getInstance_0().setDefault_1($item)
            } elseif ([JR]::instanceOf($item, [ChoiceGroup])) {
                [GameFeatureUtil]::getInstance_0().setDefault_1($item)
            }
        }
    }
}


